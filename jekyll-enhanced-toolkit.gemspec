Gem::Specification.new do |spec|
  spec.name          = "jekyll-enhanced-toolkit"
  spec.version       = Jekyll::EnhancedToolkit::VERSION
  spec.authors       = ["Bruce Fang"]
  spec.email         = ["henshao.fang@outlook.com"]

  spec.summary       = "A Jekyll plugin that enhances SEO, content, and social media previews"
  spec.description   = "This plugin automatically adds SEO metadata, reading time, excerpts, and social preview data to Jekyll posts and pages."
  spec.homepage      = "https://github.com/brucestudios/jekyll-enhanced-toolkit"
  spec.license       = "MIT"

  spec.files         = Dir["lib/**/*.rb"] + ["LICENSE.txt", "README.md"]
  spec.require_paths = ["lib"]

  spec.add_runtime_dependency "jekyll", ">= 3.0", "< 5.0"
end