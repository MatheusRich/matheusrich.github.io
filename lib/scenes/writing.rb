module Scenes
  def writing(_data)
    # ---------- Writer's room at night, 160 x 96 ----------
    b = Grid.new(160, 96, "#2a2236")
    rand = rng(11)
    # striped wallpaper above wood panelling
    2.step(159, 8) { |x| b.paint(x, 0, x + 2, 55, "#30283e") }
    b.paint(0, 56, 159, 73, "#3a2a22")
    6.step(159, 16) { |x| b.paint(x, 58, x, 72, "#2c1f19") }
    b.paint(0, 55, 159, 56, "#5a4030")
    # window with a rainy night outside
    b.paint(4, 8, 34, 48, "#5a4a5e")
    b.paint(6, 10, 32, 46, "#141a34")
    b.paint(18, 10, 19, 46, "#5a4a5e")
    b.paint(6, 27, 32, 28, "#5a4a5e")
    b.paint(2, 47, 36, 49, "#7a6a7e")
    # wooden floor
    b.paint(0, 74, 159, 95, "#4a3424")
    74.step(95, 5) { |y| b.paint(0, y, 159, y, "#382618") }
    75.step(95, 5) { |y| (((y - 75) / 5).odd? ? 9 : 27).step(159, 36) { |x| b.paint(x, y, x, y + 3, "#382618") } }
    # rug under the writer
    b.paint(26, 82, 84, 91, "#6a2a3a")
    b.paint(28, 83, 82, 90, "#8a3a4a")
    b.paint(30, 84, 80, 84, "#b85a5a")
    b.paint(30, 89, 80, 89, "#b85a5a")
    # corkboard with pinned notes
    b.paint(98, 10, 130, 33, "#8a5a34")
    b.paint(100, 12, 128, 31, "#c4955a")
    24.times do
      y = 13 + (rand.call * 18).floor
      x = 101 + (rand.call * 27).floor
      b.px[y][x] = "#a87a44"
    end
    [[102, 14, "#fff1a8"], [111, 13, "#9cd2ff"], [120, 15, "#ffc2cc"], [104, 23, "#b8f0c0"], [114, 22, "#fff1a8"], [122, 24, "#9cd2ff"]].each do |x, y, color|
      b.paint(x, y, x + 6, y + 5, color)
      b.paint(x + 1, y + 2, x + 5, y + 2, "#8a7a6a")
      b.paint(x + 1, y + 4, x + 4, y + 4, "#8a7a6a")
      b.paint(x + 3, y, x + 3, y, "#e8344a")
    end
    # desk with a drawer
    b.paint(80, 56, 152, 58, "#8a5a34")
    b.paint(80, 56, 152, 56, "#b07a48")
    b.paint(82, 59, 150, 73, "#5c3a20")
    b.paint(84, 61, 148, 73, "#4a2e1a")
    b.paint(120, 62, 146, 68, "#5c3a20")
    b.paint(131, 65, 135, 65, "#e0a83a")
    b.paint(82, 73, 85, 75, "#3a2414")
    b.paint(147, 73, 150, 75, "#3a2414")
    # stack of paper and a waste bin with crumpled drafts
    b.paint(136, 50, 148, 55, "#f6eed4")
    b.paint(136, 52, 148, 52, "#d8c8a0")
    b.paint(137, 54, 148, 54, "#d8c8a0")
    b.paint(138, 64, 146, 75, "#6a6f80")
    b.paint(139, 65, 145, 75, "#555a6a")
    b.paint(139, 62, 141, 64, "#f6eed4")
    b.paint(143, 61, 145, 64, "#ece2c4")
    b.paint(150, 72, 152, 74, "#f6eed4")
    # monitor and its stand
    b.paint(84, 34, 110, 53, "#4a4c5a")
    b.paint(84, 34, 110, 34, "#6a6c7a")
    b.paint(86, 36, 108, 51, "#1d2a3a")
    b.paint(95, 54, 99, 55, "#4a4c5a")
    b.paint(92, 55, 102, 55, "#6a6c7a")
    b.paint(88, 38, 100, 38, "#f8bb2e")
    [[41, 18], [43, 15], [45, 17], [47, 9]].each { |y, w| b.paint(88, y, 88 + w, y, "#a9b4c8") }
    # mug
    b.paint(113, 51, 117, 55, "#d63a52")
    b.paint(113, 51, 117, 51, "#ff6f85")
    b.paint(118, 52, 119, 54, "#d63a52")

    bg = to_paths(b.px, {
      "#2a2236" => "wr-wall", "#30283e" => "wr-stripe", "#3a2a22" => "wr-wood", "#2c1f19" => "wr-wood-line",
      "#141a34" => "wr-sky", "#4a3424" => "wr-floor", "#382618" => "wr-floor-line"
    })

    rain = '<g class="rain" fill="#7a8ac0">' +
      [[8, 12], [13, 20], [24, 14], [29, 22], [10, 31], [22, 34], [27, 38], [15, 40], [9, 4], [21, 6], [30, 2]].map { |x, y|
        # a second copy 40 pixels up falls into place as the first leaves the glass
        %(<rect x="#{x}" y="#{y}" width="1" height="3"/><rect x="#{x}" y="#{y - 40}" width="1" height="3"/>)
      }.join +
      "</g>"
    window = sky_window(
      id: "study-sky", glass: "M6 10h27v37H6z", width: 30, color: "#6a6f88",
      bars: '<path fill="#5a4a5e" d="M18 10h2v37h-2zM6 27h27v2H6z"/>',
      clouds: [[4, 12], [16, 16], [8, 22]], front: rain
    )
    glow = '<g class="beam"><circle cx="97" cy="44" r="20" fill="#8fd0ff" opacity=".05"/><circle cx="97" cy="44" r="13" fill="#8fd0ff" opacity=".05"/>' \
      '<path d="M116 42h7L130 56H109Z" fill="#ffd86a" opacity=".22"/><path d="M118 42h3L125 56H114Z" fill="#ffd86a" opacity=".15"/></g>'
    cursor = '<rect class="cursor" x="99" y="47" width="2" height="1" fill="#f8bb2e"/>'
    steam = '<g class="float"><path fill="#d8d0e0" opacity=".5" d="M114 47h1v2h-1zM115 45h1v2h-1z"/></g><g class="float float2"><path fill="#d8d0e0" opacity=".5" d="M116 46h1v2h-1zM115 43h1v2h-1z"/></g>'
    lamp = '<path fill="#3a3448" d="M124 54h8v2h-8zM127 50h2v4h-2zM126 47h2v3h-2zM125 44h2v3h-2zM123 42h2v2h-2z"/>' \
      '<path fill="#e0a83a" d="M115 38h9v3h-9z"/><path fill="#a8742a" d="M115 40h9v1h-9z"/><path class="lamp-lens" fill="#fff1a8" d="M117 41h5v1h-5z"/>'

    hotspots =
      hot(href: '{{ "/blog/" | relative_url }}#{{ site.posts.first.title | slugify }}', label: "Latest post", x: 84, y: 34, w: 27, h: 22, hint: [109, 35]) +
      hot(href: '{{ "/blog/categories/" | relative_url }}', label: "Categories", x: 98, y: 10, w: 33, h: 24, below: true, hint: [129, 11]) +
      hot(action: "flipLights()", label: "Lights", x: 115, y: 38, w: 17, h: 18, body: lamp, hint: [123, 38])

    {
      label: "Pixel art of Matheus in a hoodie in his study on a rainy night, thinking with a pen and a notebook next to his desk",
      under: bg + window + glow + cursor + steam,
      over: "",
      hot: hotspots,
      x: 51, y: 32
    }
  end
end
