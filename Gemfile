source "https://rubygems.org"

# Rails framework
gem "rails", "~> 8.0.2", ">= 8.0.2.1"

# The modern asset pipeline for Rails
gem "propshaft"

# ✅ Use SQLite (stable version for Windows/Ruby 3.4)

# gem "sqlite3", "~> 2.1"
gem 'pg'



# Web server
gem "puma", ">= 5.0"

# JavaScript and frontend tools
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"

# Timezone info for Windows
gem "tzinfo-data", platforms: %i[windows jruby]

# Background jobs, caching, and Action Cable
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Faster boot times via caching
gem "bootsnap", require: false

# Deployment and optimization tools
gem "kamal", require: false
gem "thruster", require: false

# Authentication
gem "devise", "~> 4.9"
gem 'devise_token_auth'
gem 'omniauth'



group :development, :test do
  # Debugging for Windows/MRI Ruby
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"

  # Security checks
  gem "brakeman", require: false

  # Ruby/Rails style guide
  gem "rubocop-rails-omakase", require: false
end
gem 'fiddle'


group :development do
  # In-browser console for debugging
  gem "web-console"
end

group :test do
  # System testing
  gem "capybara"
  gem "selenium-webdriver"
end

group :production do
  # Minify JS and handle CORS
  gem "uglifier"
  gem "rack-cors", require: "rack/cors"
end

group :development, :test do
  gem 'rspec-rails'
  gem 'factory_bot_rails'
  gem 'faker'
end
