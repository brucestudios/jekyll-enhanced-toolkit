module Jekyll
  module EnhancedToolkit
    module SocialPreview
      def self.process(site)
        # Ensure each post has social preview data
        site.posts.docs.each do |post|
          generate_for_post(post) unless post.data['social_preview'] && !post.data['social_preview'].empty?
        end
      end

      def self.generate_for_post(post)
        # Generate social preview data if not present
        unless post.data['social_preview']
          post.data['social_preview'] = {}
        end

        preview = post.data['social_preview']
        preview['title'] ||= [post.data['title'], site.config['name']].compact.join(' - ')
        preview['description'] ||= post.data['description'] || post.excerpt || ''
        preview['image'] ||= post.data['image'] || site.config['social_image'] || ''
        preview['url'] ||= "#{site.config['url']}#{post.url}"
        preview['site_name'] ||= site.config['name'] || ''
        preview['published_time'] ||= post.date.to_datetime.iso8601
      end
    end
  end
end