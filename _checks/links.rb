require 'uri'

# Use the generated canonical to support both project and domain-root Pages deployments.
root = File.read('_site/index.html')
base = URI(root[/<link rel="canonical" href="([^"]+)"/, 1]).path
pages = Dir['_site/**/index.html'].to_h do |file|
  [base + file.delete_prefix('_site/').delete_suffix('index.html'), File.read(file)]
end
pages.each do |path, html|
  abort "Missing English page language: #{path}" unless html.include?('<html lang="en">')
  html.scan(/<a href="([^"]+)"/).flatten.each do |link|
    next unless link.start_with?('#', '/')
    url = URI.join("https://example.org#{path}", link)
    target = pages.fetch(url.path)
    abort "Broken anchor on #{path}: #{link}" if url.fragment && !target.include?(%(id="#{url.fragment}"))
  end
end
puts "Checked links and anchors on #{pages.size} pages."
