module Jekyll
  module EnhancedToolkit
    module Content
      def self.process(site)
        # Optimize content for readability and SEO
        site.posts.docs.each do |post|
          # Add reading time if not present
          unless post.data['reading_time']
            words = post.content.split.size
            minutes = (words / 200.0).ceil
            post.data['reading_time'] = "#{minutes} min read"
          end
          
          # Ensure excerpt is present
          unless post.data['excerpt'] || post.excerpt
            # Generate excerpt from first 100 words
            words = post.content.split[0..99]
            post.data['excerpt'] = words.join(' ') + (words.size >= 100 ? '...' : '')
          end
        end
      end
    end
  end
end