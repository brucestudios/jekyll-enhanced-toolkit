require "jekyll/enhanced-toolkit/version"
require "jekyll/enhanced-toolkit/seo"
require "jekyll/enhanced-toolkit/content"
require "jekyll/enhanced-toolkit/social_preview"

module Jekyll
  module EnhancedToolkit
    class Error < StandardError; end

    # Hook into Jekyll's site generation process
    def self.configured(config)
      Jekyll::Hooks.register :site, :post_read do |site|
        # Initialize SEO enhancements
        Jekyll::EnhancedToolkit::SEO.process(site)
        
        # Initialize content optimizations
        Jekyll::EnhancedToolkit::Content.process(site)
        
        # Initialize social preview generators
        Jekyll::EnhancedToolkit::SocialPreview.process(site)
      end
      
      Jekyll::Hooks.register :posts, :post_init do |post|
        # Process individual posts for SEO
        Jekyll::EnhancedToolkit::SEO.process_post(post)
        
        # Generate social media previews
        Jekyll::EnhancedToolkit::SocialPreview.generate_for_post(post)
      end
    end
  end
end

# Register the plugin when loaded
Jekyll::Hooks.register :site, :after_init do |site|
  Jekyll::EnhancedToolkit.configured(site.config)
end