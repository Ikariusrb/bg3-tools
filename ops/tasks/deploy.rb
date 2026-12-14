# frozen_string_literal: true

module Ops
  module Tasks
    class Deploy < Ops::DeploymentTask
      desc 'deploy', 'Deploy via helm upgrade --install'

      def task_options
        opts.option :dry_run, type: :boolean, default: false,
          desc: 'Render and validate the chart without applying changes'
      end

      def call
        puts "Release:   #{deployment.release_name}"
        puts "Namespace: #{deployment.namespace}"
        puts "Version:   #{version}"
        puts "Mode:      #{opts.dry_run ? 'DRY RUN' : 'LIVE DEPLOYMENT'}"
        puts '-' * 80

        prepare_namespace
        Dir.chdir(Deployment::Config::HELM_ROOT.to_s) do
          Ops::Shell.run(*helm_command, display: true)
        end

        puts '=' * 80
        puts opts.dry_run ? "DRY RUN COMPLETE - to deploy for real, run: bin/ops deploy" : "✓ Successfully deployed #{deployment.release_name}"
        puts '=' * 80
      end

      private

      def version
        @version ||= Ops::Shell.capture('git', 'rev-parse', '--short=8', 'HEAD').chomp
      end

      # The namespace, with its labels (namespaceLabels in the chart's values: Pod Security, and
      # gateway/exposure, without which the routes don't attach to the Gateways), before Helm runs,
      # so they're in place before any pod or route. Not a chart template: Helm won't adopt a
      # namespace it didn't create. A dry run only says what it would set.
      def prepare_namespace
        labels = deployment.namespace_labels.map { |key, value| "#{key}=#{value}" }
        if opts.dry_run
          puts "Would label namespace #{deployment.namespace}: #{labels.join(' ')}"
          return
        end

        manifest = Ops::Shell.capture('kubectl', 'create', 'namespace', deployment.namespace,
          '--dry-run=client', '--output=yaml')
        Ops::Shell.run('kubectl', 'apply', '--server-side', '--field-manager=ops-deploy',
          '--filename=-', stdin: manifest)
        return if labels.empty?

        Ops::Shell.run('kubectl', 'label', 'namespace', deployment.namespace, '--overwrite', *labels,
          display: true)
      end

      def helm_command
        cmd = [
          'helm', 'upgrade', deployment.release_name, '.',
          '--install',
          '--set', "version=#{version}",
          '--set', "appName=#{deployment.application}",
          '--set', "environment=#{deployment.environment}",
          '--namespace', deployment.namespace,
          '--values', deployment.values_file.to_s,
          '--values', deployment.secrets_file.to_s
        ]
        cmd += ['--dry-run', '--debug'] if opts.dry_run
        cmd
      end
    end
  end
end
