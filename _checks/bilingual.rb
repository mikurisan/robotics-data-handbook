# Run after Jekyll builds. Check that language links and deep links work in both directions.
require 'yaml'
require 'uri'

def shape(value)
  case value
  when Hash then value.transform_values { |item| shape(item) }
  when Array then value.map { |item| shape(item) }
  else value.class
  end
end

en, zh = %w[en zh-CN].map { |lang| YAML.load_file("_data/i18n/#{lang}.yml") }
abort 'English and Chinese UI keys or list lengths differ' unless shape(en) == shape(zh)
YAML.load_file('_data/sources.yml').each do |id, source|
  abort "Unknown reference group: #{id}" unless en['groups'].key?(source['group'])
  %w[en zh-CN].each do |lang|
    abort "Missing #{lang} reference: #{id}" unless source[lang]&.include?('](URL)')
  end
end

# Use the generated canonical to support both project and domain-root Pages deployments.
root = File.read('_site/index.html')
base = URI(root[/<link rel="canonical" href="([^"]+)"/, 1]).path.delete_suffix('en/')
pages = Dir['_site/**/index.html'].to_h do |file|
  [base + file.delete_prefix('_site/').delete_suffix('index.html'), File.read(file)]
end
abort 'The default page must be English' unless root.include?('<html lang="en">')

pages.each do |path, html|
  switches = html.scan(/<a href="([^"]+)" lang="([^"]+)" hreflang=/)
  abort "Missing or misordered language switch: #{path}" unless switches.map(&:last) == %w[en zh-CN]
  switches.each do |target, lang|
    other = pages.fetch(target)
    abort "Wrong language: #{target}" unless other.include?(%(<html lang="#{lang}">))
    # Keep heading IDs, footnotes, publication dates and diagram counts in sync.
    pattern = / id="[^"]+"| datetime="[^"]+"|<figure class="[^"]+"/
    abort "Translation out of sync: #{path} and #{target}" unless html.scan(pattern) == other.scan(pattern)
  end
  html.scan(/<a href="([^"]+)"/).flatten.each do |link|
    next unless link.start_with?('#', '/')
    url = URI.join("https://example.org#{path}", link)
    target = pages.fetch(url.path)
    abort "Broken anchor on #{path}: #{link}" if url.fragment && !target.include?(%(id="#{url.fragment}"))
  end
end
puts "Checked bilingual links and translation structure on #{pages.size} pages."
