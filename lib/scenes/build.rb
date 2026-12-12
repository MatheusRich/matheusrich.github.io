require_relative "lib"
require_relative "home"
require_relative "speaking"
require_relative "open_source"
require_relative "writing"
require_relative "languages"
require_relative "games"
require_relative "music"

# Builds the pixel art scenes and the busts on the skill picker as SVG. The
# result still holds Liquid (links to the page's own items), which the page
# renders.
module Scenes
  TIP = /<g class="hot-tip" data-tip="(\d+)".*?<\/g>/

  # `data` is the site's _data: the scenes draw its projects and games.
  def build(data)
    reset_hotspots
    scenes = {
      "home" => home(data), "speaking" => speaking(data), "open-source" => open_source(data), "writing" => writing(data),
      "languages" => languages(data), "games" => games(data), "music" => music(data)
    }
    busts = {}
    scenes.each do |name, scene|
      art = drawn(SPRITES.fetch(name))
      scene[:sprite] = art[:paths]
      next if name == "home"

      tall = (name == "open-source") ? 34 : 30
      wide = tall + 4
      busts[name] = bust(art[:paths], "#{art[:face] - wide / 2} -1 #{wide} #{tall}")
    end
    {
      scenes: scenes.transform_values { |scene| svg(scene) },
      busts: busts
    }
  end

  # An SVG paints in document order, so a tag inside its hotspot would sit under
  # every object drawn after it. The tags move to a last layer instead, and a
  # rule per tag shows it while its hotspot is hovered or focused.
  def svg(scene)
    tips = scene[:hot].to_enum(:scan, TIP).map { Regexp.last_match }
    ids = tips.map { |tip| tip[1] }
    rule = ids.map { |id| %(.scene:has(a[data-tip="#{id}"]:is(:hover, :focus-visible)) .hot-tip[data-tip="#{id}"]) }.join(",\n")
    style = "<style>\n#{rule} {\n  visibility: visible;\n}\n</style>\n"
    style + pixel_circles(
      %(<svg viewBox="0 0 160 96" preserveAspectRatio="xMidYMid slice" shape-rendering="crispEdges" role="img" aria-label="#{scene[:label]}">) +
      scene[:under] +
      %(<g transform="translate(#{scene[:x]} #{scene[:y]})"><g class="rpg-sprite">#{scene[:sprite]}</g></g>) +
      scene[:over] + scene[:hot].gsub(TIP, "") + %(<g class="hot-tips">#{tips.map { |tip| tip[0] }.join}</g></svg>\n)
    )
  end

  # The sprites, drawn from the letter grids in lib/scenes/sprites. The busts on
  # the skill picker crop each one at the chest. The wizard's hat needs more room.
  SPRITES = {
    "home" => "hello", "writing" => "writer", "speaking" => "speaker", "open-source" => "wizard",
    "languages" => "smith", "games" => "gamer", "music" => "guitarist"
  }

  def drawn(file)
    rows, key = grid(file)
    width = rows.map(&:size).max
    colors = rows.map { |row| Array.new(width) { |x| key[row[x]] } }
    left = (file == "wizard") ? 6 : rows[8].index(/\S/)
    if file == "wizard"
      put_head(colors, left, 1, 10..)
    else
      put_head(colors, left, 0, 0..)
    end
    # The busts center on the shared head, which is 18 columns wide.
    {paths: to_paths(colors), face: left + 9}
  end

  def grid(file)
    rows_text, key_text = File.read(File.join(__dir__, "sprites", "#{file}.txt")).split("\n\n")
    [rows_text.scan(/"([^"]*)"/).flatten, key_text.scan(/"(.)" => "(#\h{6})"/).to_h]
  end

  # Every sprite wears the one head in head.txt, lined up with the left edge of
  # its own head on row 8. The wizard keeps his hat and wears the face from the
  # brows down, one row lower, under the brim.
  def put_head(colors, left, down, head_rows)
    head, key = grid("head")
    head.each_with_index do |row, y|
      next unless head_rows.include?(y)
      y += down
      from = row.index(/\S/)
      (from...row.size).each do |x|
        colors[y].fill(nil, colors[y].size, left + x - colors[y].size + 1) if left + x >= colors[y].size
        colors[y][left + x] = key[row[x]]
      end
    end
    width = colors.map(&:size).max
    colors.each { it.fill(nil, it.size, width - it.size) }
  end

  def bust(sprite, view_box)
    %(<svg viewBox="#{view_box}" shape-rendering="crispEdges" aria-hidden="true"><g class="skills__sprite">#{sprite}</g></svg>\n)
  end
end
