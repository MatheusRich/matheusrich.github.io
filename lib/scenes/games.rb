module Scenes
  def games(data)
    # ---------- Game room at night, 160 x 96 ----------
    b = Grid.new(160, 96, "#2a2040")
    # striped wallpaper
    3.step(159, 10) { |x| b.paint(x, 0, x + 3, 73, "#30264a") }
    # window with the night sky
    b.paint(6, 10, 36, 46, "#4a3a5a")
    b.paint(8, 12, 34, 44, "#141a34")
    [[11, 15], [27, 14], [16, 22], [31, 24], [12, 36], [25, 39]].each { |x, y| b.px[y][x] = "#fff1a0" }
    [[20, 17], [9, 28], [29, 33], [18, 41]].each { |x, y| b.px[y][x] = "#c8d0ff" }
    b.paint(4, 46, 38, 48, "#6a5a7a")
    # carpet floor and a rug
    b.paint(0, 74, 159, 95, "#3a2a4a")
    76.step(95, 4) { |y| ((y / 4).odd? ? 2 : 0).step(159, 4) { |x| b.px[y][x] = "#33253f" } }
    b.paint(0, 74, 159, 74, "#4a3a5a")
    b.paint(34, 80, 118, 90, "#2a6a6a")
    b.paint(36, 81, 116, 89, "#3a8a7a")
    b.paint(38, 83, 114, 83, "#f8bb2e")
    b.paint(38, 87, 114, 87, "#f8bb2e")
    # shelf for the game boxes
    b.paint(74, 30, 125, 31, "#8a5a34")
    b.paint(74, 30, 125, 30, "#b07a48")
    b.paint(77, 32, 78, 34, "#5c3a20")
    b.paint(121, 32, 122, 34, "#5c3a20")
    # TV stand
    b.paint(80, 64, 120, 73, "#4a2e1a")
    b.paint(80, 64, 120, 65, "#6a4428")
    b.paint(82, 67, 118, 72, "#3a2414")
    # the CRT TV
    b.paint(82, 38, 118, 63, "#6a5a6a")
    b.paint(82, 38, 118, 39, "#8a7a8a")
    b.paint(84, 40, 110, 61, "#2a2430")
    b.paint(86, 42, 108, 59, "#1a2a4a")
    b.paint(112, 44, 115, 47, "#3a3448")
    b.paint(112, 50, 115, 53, "#3a3448")
    b.paint(113, 56, 114, 58, "#e8344a")
    # an arcade cabinet in the corner
    b.paint(132, 28, 150, 73, "#3a2a6a")
    b.paint(132, 28, 133, 73, "#5a4a8a")
    b.paint(134, 30, 148, 35, "#6a5a4a")
    b.paint(135, 38, 147, 50, "#101828")
    b.paint(133, 52, 149, 56, "#5a4a8a")
    b.paint(136, 53, 137, 54, "#e8344a")
    b.paint(140, 53, 141, 54, "#3b86e6")
    b.paint(144, 51, 144, 53, "#1d1626")

    bg = to_paths(b.px, {
      "#2a2040" => "gm-wall", "#30264a" => "gm-stripe", "#141a34" => "gm-sky", "#fff1a0" => "gm-star", "#c8d0ff" => "gm-star2",
      "#3a2a4a" => "gm-floor", "#33253f" => "gm-floor-dot", "#4a3a5a" => "gm-floor-edge"
    })

    window = sky_window(
      id: "games-sky", glass: "M8 12h27v33H8z", width: 30,
      bars: '<path fill="#4a3a5a" d="M20 12h2v33h-2zM8 27h27v2H8z"/>',
      clouds: [[6, 15], [18, 32]]
    )
    glow = '<g class="beam"><circle cx="97" cy="51" r="20" fill="#7ab8ff" opacity=".06"/><circle cx="97" cy="51" r="12" fill="#7ab8ff" opacity=".06"/>' \
      '<circle cx="141" cy="44" r="10" fill="#7ad88a" opacity=".06"/></g>'
    # The game on the TV is always on: a little hero hops next to a blinking coin.
    tv = '<path fill="#3aa86a" d="M86 55h23v2H86z"/><path fill="#7ad88a" d="M86 55h23v1H86z"/><path fill="#8a5a34" d="M86 57h23v3H86z"/>' \
      '<path fill="#c0683a" d="M98 49h7v2h-7z"/><path fill="#e8a060" d="M98 49h7v1h-7z"/><path fill="#d8e0ff" d="M88 44h5v2h-5zM89 43h3v1h-3z"/>' \
      '<g class="hop"><path fill="#f8bb2e" d="M93 51h2v1h-2z"/><path fill="#e8344a" d="M93 52h2v2h-2z"/><path fill="#1d1626" d="M93 54h1v1h-1zM94 54h1v1h-1z"/></g>' \
      '<rect class="tw" x="101" y="46" width="1" height="2" fill="#ffd86a"/>' \
      '<path fill="#d8dce6" d="M90 68h13v4H90z"/><path fill="#ffffff" d="M90 68h13v1H90z"/><path fill="#9aa0b0" d="M90 71h13v1H90z"/><path fill="#e8344a" d="M92 70h2v1h-2z"/>'
    # The arcade is the light switch: lit at night, dark in the day.
    arcade = '<g class="powered"><path fill="#f8bb2e" d="M134 30h15v6h-15z"/><path fill="#e8344a" d="M136 32h11v2h-11z"/>' \
      '<path fill="#7ad88a" d="M137 41h3v2h-3z"/><path fill="#e8344a" d="M143 44h2v3h-2z"/><path fill="#3b86e6" d="M137 48h9v1h-9z"/></g>' \
      '<path class="unpowered" fill="#3a4a6a" d="M137 40h2v1h-2zM136 41h1v1h-1z"/>'

    box = ->(x, cover) { %(<path fill="#e8ecf6" d="M#{x} 18h8v12h-8z"/><path fill="#b8c0d8" d="M#{x + 7} 18h1v12h-1z"/>#{cover}) }

    hotspots =
      data.fetch("games").map { |game|
        hot(href: "\#{{ '#{game["name"]}' | slugify }}", label: game["name"], note: game["note"], x: game["x"], y: 18, w: 8, h: 12,
          lift: true, below: true, body: box.call(game["x"], game["cover"]), hint: [game["x"] + 7, 18])
      }.join +
      hot(href: "#rubyists-can-make-games-too-blastoff-rails-2026", label: "Rubyists can make games too!", note: "My talk at Blastoff Rails 2026", x: 82, y: 38, w: 37, h: 26, hint: [117, 39]) +
      hot(action: "flipLights()", label: "Lights", x: 132, y: 28, w: 19, h: 46, body: arcade, hint: [149, 29])

    {
      label: "Pixel art of Matheus in a hoodie in his game room at night, holding a controller and playing a platformer on a CRT TV, next to a shelf of game boxes and an arcade cabinet",
      under: bg + window + glow + tv,
      over: "",
      hot: hotspots,
      x: 53, y: 30
    }
  end
end
