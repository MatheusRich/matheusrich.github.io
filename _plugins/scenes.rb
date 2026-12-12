require_relative "../lib/scenes/build"

# `{% scene games %}` draws a page's pixel art scene, and `{% bust games %}`
# draws its skill's bust for the skill picker. The art comes from lib/scenes,
# drawn once per build. Restart `jekyll serve` after you change it.
module Jekyll
  class SceneTag < Liquid::Tag
    class << self
      attr_accessor :art
    end

    def initialize(tag_name, markup, tokens)
      super
      @kind = (tag_name == "scene") ? :scenes : :busts
      @name = Liquid::Template.parse(markup.strip)
    end

    # The art links to items on the page through Liquid, so it renders here.
    def render(context)
      self.class.art.fetch(@kind).fetch(@name.render(context)).render!(context)
    end
  end
end

Liquid::Template.register_tag("scene", Jekyll::SceneTag)
Liquid::Template.register_tag("bust", Jekyll::SceneTag)

Jekyll::Hooks.register :site, :pre_render do |site|
  art = Scenes.build(site.data)
  Jekyll::SceneTag.art = art.transform_values { |svgs| svgs.transform_values { |svg| Liquid::Template.parse(svg) } }
end
