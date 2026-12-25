set :relative_links, true

configure :development do
  # On the HTTPS dev URL (mise.toml), browsers only allow a plain WebSocket to loopback.
  if ENV['WEB_PORT']
    activate :livereload, host: '127.0.0.1', port: ENV['WEB_PORT'].to_i + 10_000
  else
    activate :livereload
  end
end

configure :build do
  activate :relative_assets
  activate :asset_hash
end
