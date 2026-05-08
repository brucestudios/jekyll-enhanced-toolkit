module Jekyll
  module EnhancedToolkit
    module SEO
      def self.process(site)
        # Ensure each post has SEO metadata
        site.posts.docs.each do |post|
          process_post(post) unless post.data['seo'] && !post.data['seo'].empty?
        end
      end

      def self.process_post(post)
        # Generate SEO metadata if not present
        unless post.data['seo']
          post.data['seo'] = {}
        end

        seo = post.data['seo']
        seo['title'] ||= [post.data['title'], site.config['name']].compact.join(' - ')
        seo['description'] ||= post.data['description'] || post.excerpt || ''
        seo['image'] ||= post.data['image'] || site.config['seo_image'] || ''
        seo['url'] ||= "#{site.config['url']}#{post.url}"
        seo['keywords'] ||= Array(post.data['tags'] || post.data['categories'] || []).join(', ')
        seo['published_time'] ||= post.date.to_datetime.iso8601
        seo['modified_time'] ||= (post.data['last_modified_at'] || post.date).to_datetime.iso8601
      end
    end
  end
end