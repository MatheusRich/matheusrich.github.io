module Scenes
  def speaking(_data)
    # ---------- Stage scene, 160 x 96 ----------
    wall = Grid.new(160, 96)
    wall.paint(0, 0, 159, 95, "#24163a")
    30.step(129, 14) { |x| wall.paint(x, 8, x, 70, "#2c1c46") }
    # projection screen with a slide
    wall.paint(36, 11, 123, 60, "#6b6f80")
    wall.paint(37, 12, 122, 59, "#e9edf6")
    wall.paint(79, 8, 81, 10, "#6b6f80")
    gem = %w[..AABBC.. .AABBBCC. DDDDDDDDD .EEFFFGG. ..EFFFG.. ...FFF... ....F....]
    gem_colors = {"A" => "#ff9aab", "B" => "#e8455e", "C" => "#b8283e", "D" => "#ff6f85", "E" => "#c42f48", "F" => "#d63a52", "G" => "#8e1a30"}
    gem.each_with_index do |row, y|
      row.each_char.with_index do |c, x|
        wall.paint(44 + x * 3, 22 + y * 3, 46 + x * 3, 24 + y * 3, gem_colors[c]) unless c == "."
      end
    end
    wall.paint(80, 24, 113, 27, "#3a4d8c")
    wall.paint(80, 33, 107, 34, "#9aa3bb")
    wall.paint(80, 38, 110, 39, "#9aa3bb")
    wall.paint(80, 43, 102, 44, "#9aa3bb")
    # floor
    wall.paint(0, 71, 159, 95, "#8a5a34")
    74.step(95, 5) { |y| wall.paint(0, y, 159, y, "#6c4326") }
    wall.paint(0, 71, 159, 71, "#b07a48")
    72.step(95, 5) { |y| ((y % 2) * 18).step(159, 36) { |x| wall.paint(x, y, x, y + 2, "#6c4326") } }
    # curtains with folds, and a scalloped valance
    (0...24).each do |x|
      color = ["#d33a50", "#b8283e", "#962034", "#b8283e"][(x / 2) % 4]
      wall.paint(x, 0, x, 74 + ((x % 6).zero? ? 1 : 0), color)
    end
    (136...160).each do |x|
      color = ["#b8283e", "#962034", "#b8283e", "#d33a50"][((x - 136) / 2) % 4]
      wall.paint(x, 0, x, 74 + ((x % 6).zero? ? 1 : 0), color)
    end
    wall.paint(0, 0, 159, 5, "#962034")
    wall.paint(0, 0, 159, 0, "#6e1424")
    0.step(159, 10) do |x|
      wall.paint(x, 6, x + 9, 6, "#962034")
      wall.paint(x + 2, 7, x + 7, 7, "#962034")
      wall.paint(x + 4, 8, x + 5, 8, "#962034")
    end
    wall.paint(0, 5, 159, 5, "#e0b04a")
    # audience heads in the foreground
    [[6, 0], [22, 2], [38, 1], [54, 0], [104, 1], [120, 0], [136, 2], [152, 1]].each do |cx, dy|
      head = Grid.new(160, 96)
      head.ellipse(cx, 93 + dy, 7, 7, true)
      head.ellipse(cx, 99 + dy, 11, 6, true)
      head.px.each_with_index { |row, y| row.each_with_index { |on, x| wall.px[y][x] = "#120a1c" if on } }
    end

    bg = to_paths(wall.px, {"#24163a" => "stage-wall", "#2c1c46" => "stage-panel"})
    spot = '<g class="beam"><path d="M70 0H90L108 81H52Z" fill="#fff6d0" opacity=".10"/><path d="M74 0H86L98 81H62Z" fill="#fff6d0" opacity=".08"/>' \
      '<path d="M62 79h36v1h4v2h-4v1H62v-1h-4v-2h4z" fill="#fff6d0" opacity=".28"/></g>'
    lamp = '<path fill="#3a3448" d="M79 3h2v3h-2zM77 6h6v3h-6z"/><path fill="#5a5470" d="M77 6h1v3h-1z"/><path class="lamp-lens" fill="#fff1a8" d="M78 9h4v1h-4z"/>'
    screen = '<g transform="translate(0 7)"><path fill="#e8344a" d="M74 23h12v1h1v8h-1v1H74v-1h-1v-8h1z"/><path fill="#fff" d="M78 25h1v1h1v1h1v1h1v1h-1v1h-1v1h-1v1h-1z"/></g>'
    latest_talk = "\#{% assign latest_talk = site.talks | sort: 'date' | last %}{{ latest_talk.title | slugify }}"

    {
      label: "Pixel art of Matheus on a stage, holding a microphone in front of a slide about Ruby",
      under: bg + spot, over: "",
      hot: hot(action: "flipLights()", label: "Lights", x: 77, y: 3, w: 6, h: 7, body: lamp, below: true, hint: [84, 4]) +
        hot(href: latest_talk, label: "Latest talk", x: 36, y: 11, w: 88, h: 50, hint: [120, 14], extra: screen),
      x: 69, y: 34
    }
  end
end
