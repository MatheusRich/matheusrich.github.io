module Scenes
  def open_source(data)
    # ---------- Night library, 160 x 96 ----------
    b = Grid.new(160, 96, "#232c4a")
    rand = rng(7)
    # stone wall
    0.step(75, 6) do |y|
      b.paint(0, y, 159, y, "#1a2038")
      ((y / 6).odd? ? 6 : 0).step(159, 12) do |x|
        b.paint(x, y, x, y + 5, "#1a2038")
        b.paint(x + 1, y + 1, x + 10, y + 1, (rand.call < 0.5) ? "#2b3658" : "#27304f")
      end
    end
    # arched window with the night sky, stars and a crescent moon
    b.paint(14, 26, 61, 66, "#596488")
    b.disc(37.5, 27, 23.5, 22, "#596488") { |_, y| y < 27 }
    b.paint(17, 26, 58, 64, "#121a3a")
    b.disc(37.5, 27, 20.5, 19, "#121a3a") { |_, y| y < 27 }
    b.disc(37.5, 27, 20.5, 19, "#18224a") { |_, y| y < 18 }
    30.times do
      x = 18 + (rand.call * 40).floor
      y = 10 + (rand.call * 52).floor
      inside = y >= 26 || ((x + 0.5 - 37.5) / 20.5)**2 + ((y + 0.5 - 27) / 19)**2 <= 1
      b.px[y][x] = (rand.call < 0.3) ? "#fff1a8" : "#c8d4ff" if inside
    end
    b.disc(47, 22, 6, 6, "#fff4c8")
    b.disc(49.5, 20.5, 5.2, 5.2, "#121a3a")
    b.disc(47, 22, 6, 6, "#e8dca8") { |x, _| x <= 42 }
    b.paint(37, 9, 38, 64, "#3a4466")
    b.paint(17, 40, 58, 41, "#3a4466")
    b.paint(12, 65, 63, 67, "#6a7498")
    b.paint(12, 68, 63, 68, "#3a4466")
    # bookshelf full of books
    b.paint(104, 14, 155, 75, "#4a2e1a")
    b.paint(106, 16, 153, 75, "#2a1a10")
    book_colors = [["#c0392b", "#8e2a20"], ["#2a9a8e", "#1a6a62"], ["#e0a83a", "#a8742a"], ["#5c42b4", "#3e2a86"], ["#3b86e6", "#2459aa"], ["#97c475", "#5f8a45"], ["#d8d0c0", "#a89c88"]]
    books = data.fetch("open_source")
    [26, 42, 58, 74].each do |shelf_y|
      # The project books stand in these gaps, with a little room on each side.
      reserved = books.select { |book| book["shelf_y"] == shelf_y }.map { |book| [book["x"] - 2, book["x"] + 4] }
      b.paint(104, shelf_y, 155, shelf_y + 1, "#6a4428")
      b.paint(104, shelf_y, 155, shelf_y, "#8a5a34")
      x = 107
      while x < 152
        w = 2 + (rand.call * 3).floor
        h = [8 + (rand.call * 6).floor, (shelf_y == 26) ? 10 : 13].min
        gap = reserved.find { |from, to| x + w >= from && x <= to }
        if gap
          x = gap[1] + 1
          next
        end
        if rand.call < 0.12
          x += 3
          next
        end
        color, dark = book_colors[(rand.call * book_colors.size).floor]
        w2 = [w, 152 - x].min
        b.paint(x, shelf_y - h, x + w2 - 1, shelf_y - 1, color)
        b.paint(x + w2 - 1, shelf_y - h, x + w2 - 1, shelf_y - 1, dark)
        b.paint(x, shelf_y - h + 2, x + w2 - 2, shelf_y - h + 2, "#f2c14e") if h > 10
        x += w2 + ((rand.call < 0.3) ? 1 : 0)
      end
    end
    b.paint(104, 14, 155, 15, "#8a5a34")
    # candles on the shelf top
    [110, 146].each do |cx|
      b.paint(cx, 8, cx + 2, 13, "#efe6cf")
      b.paint(cx + 2, 8, cx + 2, 13, "#c8bca0")
      b.paint(cx + 1, 7, cx + 1, 7, "#2a1a10")
    end
    # stone floor
    b.paint(0, 76, 159, 95, "#2a2440")
    76.step(95, 6) { |y| b.paint(0, y, 159, y, "#1e1a30") }
    76.step(95, 6) { |y| (((y - 76) / 6).odd? ? 0 : 10).step(159, 20) { |x| b.paint(x, y, x, y + 5, "#1e1a30") } }
    b.paint(0, 76, 159, 76, "#3a3258")
    # moonlight falling on the floor
    moonlight = '<path d="M17 64H58L76 92H30Z" fill="#c8d4ff" opacity=".07"/>'

    bg = to_paths(b.px, {
      "#232c4a" => "lib-wall", "#2b3658" => "lib-brick", "#27304f" => "lib-brick2", "#1a2038" => "lib-mortar",
      "#121a3a" => "lib-sky", "#18224a" => "lib-sky-top", "#fff1a8" => "lib-star", "#c8d4ff" => "lib-star2",
      "#2a2440" => "lib-floor", "#1e1a30" => "lib-floor-line", "#3a3258" => "lib-floor-edge",
      "#fff4c8" => "lib-moon", "#e8dca8" => "lib-moon-shade"
    })
    # a sun where the moon was, shown only in the day
    sun = '<g class="sun"><path fill="#ffd86a" d="M45 17h5v1h2v2h1v5h-1v2h-2v1h-5v-1h-2v-2h-1v-5h1v-2h2z"/>' \
      '<path fill="#fff4c8" d="M45 19h3v1h-3zM44 20h2v2h-2z"/>' \
      '<path fill="#ffd86a" d="M47 13h1v2h-1zM47 30h1v2h-1zM38 22h2v1h-2zM55 22h2v1h-2zM41 15h1v1h-1zM53 15h1v1h-1zM41 29h1v1h-1zM53 29h1v1h-1z"/></g>'
    window = sky_window(
      id: "library-sky", glass: "M17 26h42v39H17z#{pixel_ellipse(37.5, 27, 20.5, 19)}", width: 45,
      bars: '<path fill="#3a4466" d="M37 9h2v56h-2zM17 40h42v2H17z"/>',
      clouds: [[20, 14], [40, 30], [24, 48]]
    )
    glow = '<g fill="#6fe3d4"><circle cx="94" cy="54" r="22" opacity=".06"/><circle cx="94" cy="54" r="13" opacity=".08"/><circle cx="94" cy="54" r="7" opacity=".1"/></g>'
    circle = %(<g fill="#3fd0c0"><path d="#{pixel_ellipse(80, 85, 30, 5.5, true)}" opacity=".7"/><path d="#{pixel_ellipse(80, 85, 24, 4, true)}" opacity=".4"/></g>) +
      '<g fill="#bffcf4" class="runes"><rect x="54" y="84" width="1" height="1"/><rect x="66" y="80" width="1" height="1"/><rect x="94" y="80" width="1" height="1"/><rect x="106" y="85" width="1" height="1"/><rect x="80" y="90" width="1" height="1"/><rect x="80" y="79" width="1" height="1"/></g>'
    flames = '<g class="flame"><path fill="#ffd86a" d="M110 4h3v3h-3z"/><path fill="#fff4c8" d="M111 5h1v2h-1z"/><path fill="#ffd86a" d="M146 4h3v3h-3z"/><path fill="#fff4c8" d="M147 5h1v2h-1z"/></g>'
    sparkles = '<g fill="#bffcf4"><rect class="tw tw1" x="68" y="30" width="1" height="1"/><rect class="tw tw2" x="122" y="34" width="1" height="1"/><rect class="tw tw3" x="96" y="20" width="1" height="1"/><rect class="tw tw1" x="130" y="50" width="1" height="1"/><rect class="tw tw2" x="86" y="12" width="1" height="1"/></g>'
    gems = '<g class="float"><path fill="#ea4a64" d="M74 18h3v1h1v1h-1v1h-1v1h-1v-1h-1v-1h-1v-1h1z"/><path fill="#ffc2cc" d="M74 18h1v1h-1z"/></g>' \
      '<g class="float float2"><path fill="#ea4a64" d="M92 30h3v1h1v1h-1v1h-1v1h-1v-1h-1v-1h-1v-1h1z"/><path fill="#ffc2cc" d="M92 30h1v1h-1z"/></g>'

    special_book = ->(book) {
      x, shelf_y, h = book.values_at("x", "shelf_y", "h")
      top = shelf_y - h
      %(<path fill="#{book["color"]}" d="M#{x} #{top}h4v#{h}h-4z"/><path fill="#{book["dark"]}" d="M#{x + 3} #{top}h1v#{h}h-1z"/>) +
        %(<path fill="#{book["band"]}" d="M#{x} #{top + 1}h4v1h-4zM#{x} #{shelf_y - 3}h4v1h-4z"/><path fill="#{book["band"]}" d="M#{x + 1} #{top + 4}h2v2h-2z"/>)
    }
    hotspots = books.map { |book|
      hot(href: "\#{{ '#{book["name"]}' | slugify }}", label: book["name"], note: book["note"],
        x: book["x"], y: book["shelf_y"] - book["h"], w: 4, h: book["h"], lift: true, body: special_book.call(book))
    }.join +
      hot(href: "#github", label: "My GitHub", x: 83, y: 59, w: 14, h: 8, hint: [97, 58]) +
      hot(action: "flipLights()", label: "Lights", x: 109, y: 4, w: 5, h: 10, below: true, hint: [114, 6]) +
      hot(action: "flipLights()", label: "Lights", x: 145, y: 4, w: 5, h: 10, below: true, hint: [150, 6])

    {
      hot: hotspots,
      label: "Pixel art of Matheus as a wizard in a library at night, holding a staff and a floating book of glowing code",
      under: bg + sun + window + moonlight + glow + circle + flames,
      over: sparkles + gems,
      x: 61, y: 36
    }
  end
end
