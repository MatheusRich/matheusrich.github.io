module Scenes
  extend self

  # A whole number prints without ".0", so coordinates read 12, not 12.0.
  def n(value)
    (value.is_a?(Float) && value == value.floor) ? value.to_i.to_s : value.to_s
  end

  # Rounds half up, like JavaScript's Math.round, which the art was tuned on.
  def round(value)
    (value + 0.5).floor
  end

  # A grid of pixels, each a color or nil.
  class Grid
    attr_reader :w, :h, :px

    def initialize(w, h, fill = nil)
      @w = w
      @h = h
      @px = Array.new(h) { Array.new(w, fill) }
    end

    def set(x, y, value)
      @px[y][x] = value if inside?(x, y)
    end

    def rect(x0, y0, x1, y1, value)
      (y0..y1).each { |y| (x0..x1).each { |x| set(x, y, value) } }
    end
    alias_method :paint, :rect

    def ellipse(cx, cy, rx, ry, value, &test)
      h.times do |y|
        w.times do |x|
          dx = (x + 0.5 - cx) / rx
          dy = (y + 0.5 - cy) / ry
          set(x, y, value) if dx * dx + dy * dy <= 1 && (test.nil? || test.call(x, y))
        end
      end
    end
    alias_method :disc, :ellipse

    private

    def inside?(x, y)
      x >= 0 && y >= 0 && x < w && y < h
    end
  end

  # `themed` maps a color to a CSS variable, so the page can swap it for day
  # and night. The color stays as the fallback.
  def to_paths(colors, themed = {})
    paths = Hash.new { |hash, color| hash[color] = +"" }
    colors.each_with_index do |row, y|
      x = 0
      while x < row.size
        color = row[x]
        run = 1
        run += 1 while x + run < row.size && row[x + run] == color
        paths[color] << "M#{x} #{y}h#{run}v1h-#{run}z" if color
        x += run
      end
    end
    paths.map do |color, d|
      if themed[color]
        %(<path style="fill:var(--#{themed[color]},#{color})" d="#{d}"/>)
      else
        %(<path fill="#{color}" d="#{d}"/>)
      end
    end.join
  end

  # A seeded random number generator (mulberry32), so a scene's random stars
  # and books land in the same places on every build.
  def rng(seed)
    int32 = ->(v) { ((v + 0x80000000) & 0xffffffff) - 0x80000000 }
    ushr = ->(v, bits) { (v & 0xffffffff) >> bits }
    lambda do
      seed = int32.call(seed + 0x6d2b79f5)
      t = int32.call((seed ^ ushr.call(seed, 15)) * (1 | seed))
      t = int32.call(t + int32.call((t ^ ushr.call(t, 7)) * (61 | t))) ^ t
      ushr.call(t ^ ushr.call(t, 14), 0) / 4294967296.0
    end
  end

  # Each hotspot gets a number, so its name tag can be found again once the
  # tags move to their own layer.
  def reset_hotspots
    @hotspots = 0
  end

  # A clickable object in a scene. It shows a pixel ring and a name tag on
  # hover or focus, and a faint sparkle the rest of the time so people on
  # touch screens can tell it does something.
  def hot(label:, x:, y:, w:, h:, href: nil, action: nil, note: nil, body: "", extra: "", lift: false, below: false, hint: nil)
    id = (@hotspots += 1)
    tip_w = round([label.length * 2.5, note ? note.length * 1.8 : 0].max + 4)
    tip_h = note ? 11 : 7
    cx = x + w / 2.0
    # Phones crop the scene to its middle square (x 32 to 128), so a tag for an
    # object in that square stays in it. Other tags only stay in the scene.
    left, right = (cx > 32 && cx < 128) ? [33, 127] : [1, 159]
    tx = round(cx - tip_w / 2.0).clamp(left, right - tip_w)
    # The top of the scene fades out, so a tag that would start there goes below.
    ty = (below || y - tip_h - 4 < 7) ? y + h + 4 : y - tip_h - 4
    hx, hy = hint || [x + w - 1, y]
    target = action ? %(href="#" role="button" onclick="#{action}; return false") : %(href="#{href}")
    text = if note
      %(<text x="#{tx + 2}" y="#{n(ty + 5.3)}" fill="#1e2022" font-family="VT323, monospace" font-size="6.25" stroke="#1e2022" stroke-width=".08">#{label}</text>) +
        %(<text x="#{tx + 2}" y="#{n(ty + 9.4)}" fill="#5a4220" font-family="VT323, monospace" font-size="4.5">#{note}</text>)
    else
      %(<text x="#{n(tx + tip_w / 2.0)}" y="#{n(ty + 5.3)}" text-anchor="middle" fill="#1e2022" font-family="VT323, monospace" font-size="6.25">#{label}</text>)
    end

    # A switch draws its object outside the link, so the object stays when the
    # page hides the switch because JavaScript is off.
    (action ? body : "") +
      %(<a class="hot#{" lift" if lift}#{" lights" if action}" #{target} aria-label="#{label}" data-tip="#{id}">) +
      (action ? "" : %(<g class="hot-body">#{body}</g>)) + (extra.empty? ? "" : %(<g class="hot-extra">#{extra}</g>)) +
      %(<rect x="#{x}" y="#{y}" width="#{w}" height="#{h}" fill="transparent"/>) +
      %(<g class="hot-ring" fill="none" stroke-width=".7"><rect x="#{n(x - 1.2)}" y="#{n(y - 1.2)}" width="#{n(w + 2.4)}" height="#{n(h + 2.4)}" stroke="#1e2022"/>) +
      %(<rect x="#{n(x - 0.5)}" y="#{n(y - 0.5)}" width="#{w + 1}" height="#{h + 1}" stroke="#ffd86a"/></g>) +
      %(<path class="hot-hint" fill="#fff1a8" d="M#{hx} #{hy - 1}h1v1h1v1h-1v1h-1v-1h-1v-1h1z"/>) +
      %(<g class="hot-tip" data-tip="#{id}" aria-hidden="true"><rect x="#{tx}" y="#{ty}" width="#{tip_w}" height="#{tip_h}" fill="#f8bb2e"/>) +
      text + "</g></a>"
  end

  # A filled ellipse, or only its one-pixel edge, as a path of whole pixels.
  def pixel_ellipse(cx, cy, rx, ry, ring = false)
    inside = ->(x, y) { ((x + 0.5 - cx) / rx)**2 + ((y + 0.5 - cy) / ry)**2 <= 1 }
    d = +""
    ((cy - ry).floor..(cy + ry).ceil).each do |y|
      run = nil
      ((cx - rx).floor..((cx + rx).ceil + 1)).each do |x|
        on = inside.call(x, y) &&
          (!ring || !inside.call(x - 1, y) || !inside.call(x + 1, y) || !inside.call(x, y - 1) || !inside.call(x, y + 1))
        run = x if on && run.nil?
        if !on && run
          d << "M#{run} #{y}h#{x - run}v1h-#{x - run}z"
          run = nil
        end
      end
    end
    d
  end

  # Smooth circles turn into pixel discs, so glows match the pixel art.
  def pixel_circles(svg)
    svg.gsub(/<circle cx="([\d.]+)" cy="([\d.]+)" r="([\d.]+)"/) do
      %(<path d="#{pixel_ellipse($1.to_f, $2.to_f, $3.to_f, $3.to_f)}")
    end
  end

  # A small pixel cloud, 10 pixels wide and 4 tall, with its top left at x, y.
  def cloud(x, y)
    [[3, 6], [1, 8], [0, 9], [1, 8]].each_with_index.map do |(x0, x1), dy|
      "M#{x + x0} #{y + dy}h#{x1 - x0 + 1}v1h-#{x1 - x0 + 1}z"
    end.join
  end

  # What happens behind a window's glass: drifting clouds and anything else (like
  # rain), clipped to the glass, with the window bars drawn again on top.
  def sky_window(id:, glass:, bars:, clouds:, width:, front: "", color: nil)
    drifting = clouds.each_with_index.map do |(x, y), i|
      %(<g class="drift" style="--drift:#{width}px;animation-delay:-#{i * 9}s"><path class="cloud"#{%( style="fill:#{color}") if color} d="#{cloud(x, y)}"/></g>)
    end.join
    %(<clipPath id="#{id}"><path d="#{glass}"/></clipPath><g clip-path="url(##{id})">#{drifting}#{front}</g>#{bars})
  end

  # Draws text from a grid of rows: each character in `colors` becomes one path
  # of single pixels in its color.
  def pixels(rows, ox, oy, colors)
    colors.map do |char, fill|
      d = +""
      rows.each_with_index do |row, y|
        row.each_char.with_index { |c, x| d << "M#{ox + x} #{oy + y}h1v1h-1z" if c == char }
      end
      %(<path fill="#{fill}" d="#{d}"/>)
    end.join
  end
end
