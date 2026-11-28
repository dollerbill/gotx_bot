# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.3.6'

gem 'bootsnap', '>= 1.4.4', require: false
gem 'connection_pool', '< 4'
gem 'discordrb', git: 'https://github.com/shardlab/discordrb.git', ref: 'main'
gem 'dotenv-rails'
gem 'json', '< 3'
gem 'pagy'
gem 'pg', '~> 1.7'
gem 'puma', '~> 7.2'
gem 'rack-attack'
gem 'rails', '~> 8.0.5'
gem 'redis', '~> 5.4'
gem 'sentry-rails'
gem 'sentry-ruby'
gem 'sprockets-rails'
gem 'tailwindcss-rails'
gem 'textacular', '~> 5.0'

group :development, :ci do
  gem 'brakeman', require: false
  gem 'bundler-audit', require: false
end

group :development, :test do
  gem 'factory_bot_rails'
  gem 'irb'
  gem 'pry-byebug'
  gem 'rspec-rails', '~> 6.1.0'
end

group :development do
  gem 'annotate'
  gem 'listen', '~> 3.10'
  gem 'rubocop', require: false
  gem 'spring'
  gem 'whenever', require: false
end

group :test do
  gem 'database_cleaner-active_record', '~> 2.2'
  gem 'shoulda-matchers', '~> 8.0'
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]
