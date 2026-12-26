set :relative_links, true

configure :build do
  activate :relative_assets
  activate :asset_hash
end
