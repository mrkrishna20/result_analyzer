# filepath: config/initializers/sidekiq.rb
require "sidekiq"
require "sidekiq/scheduler"

# Use WSL IP for Redis connection from Windows
redis_url = ENV.fetch("REDIS_URL", "redis://127.0.0.1:6379/0")

Sidekiq.configure_client do |config|
  config.redis = { url: redis_url, size: 10, pool_name: "internal" }
end

Sidekiq.configure_server do |config|
  config.redis = { url: redis_url, size: 10, pool_name: "internal" }
end