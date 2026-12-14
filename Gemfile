source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.1.4"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft"
# Use sqlite3 as the database for Active Record
gem "sqlite3", ">= 2.1"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"
# Bundle and transpile JavaScript [https://github.com/rails/jsbundling-rails]
gem "jsbundling-rails"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"
# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"
# Bundle and process CSS [https://github.com/rails/cssbundling-rails]
gem "cssbundling-rails"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Use the database-backed adapters for Rails.cache, Active Job, and Action Cable
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem "kamal", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
# gem "image_processing", "~> 1.2"
gem "phlex", "~> 2.0"
gem "phlex-rails", "~> 2.3"
gem "heroicon", "~> 1.0"
gem "mechanize", "~> 2.14"
# merge Tailwind CSS classes in Rails views, upgrade to 1.0 when upgrading to tailwind v4
gem "tailwind_merge", "< 1.0"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "pry", "~> 0.15.2"
  gem "pry-rails", "~> 0.3.11"

  gem "factory_bot_rails", "~> 6.5"

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", require: false
  gem "rubocop"
  gem "rubocop-rails"
  gem "rubocop-discourse"
  gem "ffaker"
end

group :test do
  gem "rspec", "~> 3.13"
  gem "rspec-rails", "~> 8.0"
  gem "rspec-github", "~> 3.0"
  gem "annotaterb", "~> 4.17"
  gem "shoulda-matchers", '~> 6.0'
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"
end

# Operational CLI framework: the public ops-cli gem (formerly the private janus-ops). Provides
# the `bin/ops` executable; tasks live in ops/. Excluded from the production image (BUNDLE_WITHOUT
# in the Dockerfile). Prereleases until 1.0.0, so the requirement names one.
group :ops do
  gem "ops-cli", "~> 1.0.0.pre"
end

