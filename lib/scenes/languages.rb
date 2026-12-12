module Scenes
  def languages(_data)
    # ---------- Forge workshop, 160 x 96 ----------
    b = Grid.new(160, 96, "#3a3036")
    rand = rng(23)
    # stone wall
    0.step(73, 7) do |y|
      b.paint(0, y, 159, y, "#2a2228")
      ((y / 7).odd? ? 7 : 0).step(159, 14) do |x|
        b.paint(x, y, x, y + 6, "#2a2228")
        b.paint(x + 1, y + 1, x + 12, y + 1, (rand.call < 0.5) ? "#453a40" : "#40353b")
      end
    end
    # window with the night outside
    b.paint(132, 16, 153, 39, "#5a4a3a")
    b.paint(134, 18, 151, 37, "#141a34")
    b.paint(142, 18, 143, 37, "#5a4a3a")
    b.paint(134, 27, 151, 28, "#5a4a3a")
    b.paint(136, 20, 136, 20, "#fff1a8")
    b.paint(149, 22, 149, 22, "#c8d4ff")
    b.paint(139, 33, 139, 33, "#c8d4ff")
    # stone floor
    b.paint(0, 74, 159, 95, "#2e2a30")
    74.step(95, 6) { |y| b.paint(0, y, 159, y, "#242026") }
    74.step(95, 6) { |y| (((y - 74) / 6).odd? ? 4 : 16).step(159, 24) { |x| b.paint(x, y, x, y + 5, "#242026") } }
    b.paint(0, 74, 159, 74, "#4a4250")
    # the forge: a brick hearth under a hood and chimney
    b.paint(14, 0, 34, 20, "#4a4048")
    b.paint(14, 0, 15, 20, "#5a5058")
    b.paint(33, 0, 34, 20, "#3a3238")
    b.paint(8, 21, 40, 26, "#4a4048")
    b.paint(8, 21, 40, 21, "#5a5058")
    b.paint(6, 27, 42, 73, "#6a3a2c")
    29.step(73, 4) do |y|
      b.paint(6, y, 42, y, "#4a281e")
      (6 + ((y - 29) / 4 % 2) * 4).step(42, 8) { |x| b.paint(x, y, x, y + 3, "#4a281e") }
    end
    b.paint(12, 44, 36, 64, "#1a0e0a")
    b.paint(14, 56, 34, 64, "#c0392b")
    b.paint(16, 54, 32, 60, "#f07a2a")
    b.paint(19, 52, 29, 58, "#ffb040")
    b.paint(22, 55, 26, 58, "#fff3b4")
    b.paint(10, 65, 38, 67, "#5a5058")
    # a rack of finished blades
    b.paint(98, 38, 128, 40, "#5c3a20")
    # pegs for the blades, which are links and drawn with the hotspots
    [104, 113, 122].each { |x| b.paint(x - 1, 32, x + 3, 33, "#5c3a20") }
    # blueprint of Lit pinned to the wall
    b.paint(43, 7, 65, 25, "#2a4a8a")
    b.paint(44, 8, 64, 24, "#3a5a9a")
    # a syntax tree: a root node branching into four leaves
    node = ->(x, y) { b.paint(x, y, x + 2, y + 1, "#cfe0ff") }
    node.call(53, 10)
    b.paint(54, 12, 54, 13, "#cfe0ff")
    b.paint(48, 14, 60, 14, "#cfe0ff")
    b.paint(48, 15, 48, 16, "#cfe0ff")
    b.paint(60, 15, 60, 16, "#cfe0ff")
    node.call(47, 17)
    node.call(59, 17)
    b.paint(48, 19, 48, 19, "#cfe0ff")
    b.paint(46, 20, 50, 20, "#cfe0ff")
    node.call(45, 21)
    node.call(49, 21)
    b.paint(60, 19, 60, 20, "#cfe0ff")
    node.call(59, 21)
    b.paint(54, 7, 54, 7, "#e8344a")
    # anvil, with a bucket and a barrel beside it
    b.paint(86, 58, 114, 61, "#5a5e70")
    b.paint(84, 58, 86, 59, "#5a5e70")
    b.paint(86, 58, 114, 58, "#8a8ea0")
    b.paint(93, 62, 107, 66, "#4a4e5c")
    b.paint(89, 67, 111, 73, "#3a3e4a")
    b.paint(89, 67, 111, 67, "#5a5e70")
    b.paint(118, 64, 126, 73, "#5c3a20")
    b.paint(118, 64, 126, 64, "#8a5a34")
    b.paint(119, 66, 125, 66, "#3a6a9a")
    b.paint(136, 52, 154, 73, "#6a4428")
    b.paint(136, 56, 154, 57, "#3a3e4a")
    b.paint(136, 68, 154, 69, "#3a3e4a")
    b.paint(136, 52, 154, 52, "#8a5a34")

    bg = to_paths(b.px, {
      "#3a3036" => "fg-wall", "#453a40" => "fg-brick", "#40353b" => "fg-brick2", "#2a2228" => "fg-mortar",
      "#141a34" => "fg-sky", "#fff1a8" => "fg-star", "#c8d4ff" => "fg-star2", "#2e2a30" => "fg-floor", "#242026" => "fg-floor-line", "#4a4250" => "fg-floor-edge",
      "#c0392b" => "fg-coal", "#f07a2a" => "fg-coal2", "#ffb040" => "fg-coal3", "#fff3b4" => "fg-coal4"
    })

    window = sky_window(
      id: "forge-sky", glass: "M134 18h18v20h-18z", width: 22,
      bars: '<path fill="#5a4a3a" d="M142 18h2v20h-2zM134 27h18v2h-18z"/>',
      clouds: [[134, 20], [140, 31]]
    )
    glow = '<g class="beam"><circle cx="24" cy="56" r="30" fill="#ff8a3a" opacity=".07"/><circle cx="24" cy="56" r="18" fill="#ff8a3a" opacity=".08"/></g>' \
      '<circle cx="97" cy="56" r="8" fill="#ffb040" opacity=".12"/>'
    # The fire in the forge is the light switch: it burns at night and goes out in the day.
    fire = '<g class="flame"><path fill="#ffb040" d="M18 50h2v2h-2zM24 48h2v4h-2zM30 50h2v2h-2z"/><path fill="#fff1a8" d="M24 50h1v2h-1z"/></g>'
    sparks = '<g fill="#ffd86a"><rect class="tw" x="92" y="50" width="1" height="1"/><rect class="tw tw2" x="101" y="48" width="1" height="1"/>' \
      '<rect class="tw tw3" x="96" y="46" width="1" height="1"/><rect class="tw tw2" x="105" y="52" width="1" height="1"/><rect class="tw" x="88" y="53" width="1" height="1"/></g>' \
      '<g class="float"><path fill="#9a8a90" opacity=".35" d="M22 0h3v2h-3zM26 2h2v2h-2z"/></g>'
    ingot = '<path fill="#ff8a3a" d="M91 55h12v3H91z"/><path fill="#ffd86a" d="M92 55h10v1H92z"/><path fill="#fff1a8" d="M94 55h4v1h-4z"/><path fill="#c0392b" d="M91 57h12v1H91z"/>'

    blade = ->(x, color, edge) {
      %(<path fill="#{color}" d="M#{x} 15h3v17h-3zM#{x + 1} 14h1v1h-1z"/><path fill="#{edge}" d="M#{x + 2} 15h1v17h-1z"/>) +
        %(<path fill="#8a5a34" d="M#{x} 34h3v4h-3z"/>)
    }
    blades = [
      {x: 104, color: "#e8455e", edge: "#a51e3a", label: "Ruby"},
      {x: 113, color: "#f08ab8", edge: "#b8507e", label: "Spinel"},
      {x: 122, color: "#bff4f8", edge: "#6ab8c8", label: "Crystal"}
    ]

    # bunting with the languages Matheus speaks, on a string between two nails
    bunting = '<path fill="#3a3448" d="M92 3h1v1h-1zM128 3h1v1h-1z"/>' \
      '<path fill="#5c3a20" d="M93 4h4v1h-4zM97 5h27v1h-27zM124 4h4v1h-4z"/>'
    brazil = '<path fill="#2a9a4a" d="M95 6h9v6h-9z"/><path fill="#f8d038" d="M98 7h3v1h-3zM96 8h7v2h-7zM98 10h3v1h-3z"/><path fill="#2a4a9a" d="M98 8h3v2h-3z"/>'
    usa = '<path fill="#f6eed4" d="M106 6h9v6h-9z"/><path fill="#d63a42" d="M106 6h9v1h-9zM106 8h9v1h-9zM106 10h9v1h-9z"/><path fill="#2a4a9a" d="M106 6h4v3h-4z"/>'
    italy = '<path fill="#2a9a4a" d="M117 6h3v6h-3z"/><path fill="#f6eed4" d="M120 6h3v6h-3z"/><path fill="#d63a42" d="M123 6h3v6h-3z"/>'

    hotspots =
      blades.map { |bl|
        hot(href: "\#{{ '#{bl[:label]}' | slugify }}", label: bl[:label], x: bl[:x], y: 14, w: 3, h: 24, lift: true, below: true,
          body: blade.call(bl[:x], bl[:color], bl[:edge]), hint: [bl[:x] + 3, 15])
      }.join +
      hot(href: "#lit", label: "Lit", x: 91, y: 55, w: 12, h: 3, lift: true, body: ingot, hint: [103, 54]) +
      hot(href: "#ruby-internals-a-guide-for-rails-developers-railsconf-2025", label: "Talk: Ruby Internals", x: 43, y: 7, w: 23, h: 19, below: true, hint: [64, 8]) +
      hot(href: '{{ "/google-translate-vs-chatgpt-what-about-portuguese/" | relative_url }}', label: "Portuguese", note: "My native language", x: 95, y: 6, w: 9, h: 6, body: brazil, below: true, hint: [103, 6]) +
      hot(href: '{{ "/me-and-gsoc/" | relative_url }}', label: "English", note: "Working in it since GSoC 2019", x: 106, y: 6, w: 9, h: 6, body: usa, below: true, hint: [114, 6]) +
      hot(href: '{{ "/2022-in-review/#im-learning-italian" | relative_url }}', label: "Italian", note: "Learning since 2022", x: 117, y: 6, w: 9, h: 6, body: italy, below: true, hint: [125, 6]) +
      hot(action: "flipLights()", label: "Lights", x: 12, y: 44, w: 25, h: 21, body: fire, hint: [36, 45])

    {
      label: "Pixel art of Matheus as a smith in a forge, raising a hammer over a glowing ingot on an anvil, next to a blueprint of a syntax tree, under bunting with the flags of Brazil, the United States and Italy",
      under: bg + window + glow + sparks + bunting,
      over: "",
      hot: hotspots,
      x: 62, y: 28
    }
  end
end
