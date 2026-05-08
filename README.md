# Jekyll Enhanced Toolkit

A Jekyll plugin that automatically enhances your site with SEO metadata, reading time, excerpts, and social preview data.

## Features

- **SEO Enhancement**: Automatically adds SEO metadata (title, description, image, URL, keywords, published/modified times) to posts and pages.
- **Content Optimization**: Adds reading time and generates excerpts if missing.
- **Social Media Previews**: Generates Open Graph and Twitter Card data for better sharing on social platforms.

## Installation

Add this line to your Jekyll site's `Gemfile`:

```ruby
gem "jekyll-enhanced-toolkit"
```

And then execute:

```bash
bundle install
```

Or install it yourself as:

```bash
gem install jekyll-enhanced-toolkit
```

## Usage

In your Jekyll site's `_config.yml`, add the plugin to the plugins list:

```yaml
plugins:
  - jekyll-enhanced-toolkit
```

The plugin will automatically process your posts and pages during site generation.

## Configuration

You can set default values in your `_config.yml`:

```yaml
name: "Your Site Name"
url: "https://yoursite.com"
seo_image: "/path/to/default-seo-image.jpg"
social_image: "/path/to/default-social-image.jpg"
```

## How It Works

The plugin uses Jekyll hooks to process each post and page:

1. **SEO Module**: Ensures each post has SEO metadata, falling back to defaults or generating from existing content.
2. **Content Module**: Adds reading time (based on 200 WPM) and generates an excerpt from the first 100 words if none exists.
3. **Social Preview Module**: Generates Open Graph/Twitter Card data for social sharing.

## Development

To install this gem onto your local machine, run:

```bash
bundle exec rake install
```

To release a new version, update the version number in `lib/jekyll/enhanced-toolkit/version.rb`, then run:

```bash
bundle exec rake release
```

This will create a git tag for the version, push git commits and tags, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/brucestudios/jekyll-enhanced-toolkit.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
