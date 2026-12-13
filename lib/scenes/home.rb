module Scenes
  def home(_data)
    # ---------- Brasília at night, 160 x 96 ----------
    b = Grid.new(160, 96, "#141a34")
    rand = rng(7)
    # sky in bands that get lighter toward the horizon, dithered at each edge
    bands = [[0, "#10142c"], [20, "#141a34"], [38, "#1c2244"], [52, "#262c54"]]
    bands.each_with_index do |(y0, color), i|
      y1 = bands[i + 1] ? bands[i + 1][0] - 1 : 65
      b.paint(0, y0, 159, y1, color)
      0.step(159, 2) { |x| b.px[y0][x] = bands[i - 1][1] } if i > 0
    end
    26.times do
      x = (rand.call * 160).floor
      y = (rand.call * 44).floor
      b.px[y][x] = "#fff1a0" unless x > 48 && x < 112 && y > 5 && y < 18
    end
    # a crescent moon
    disk = ->(cx, cy, r, color) {
      ((cy - r)..(cy + r)).each { |y| ((cx - r)..(cx + r)).each { |x| b.px[y][x] = color if (x - cx)**2 + (y - cy)**2 <= r * r + r } }
    }
    disk.call(141, 12, 4, "#fff4c8")
    disk.call(143, 11, 4, "#10142c")
    # the ministries of the Esplanada, in a row of slabs with lit windows
    2.step(73, 9) do |x|
      b.paint(x, 56, x + 5, 65, "#202848")
      58.step(64, 2) { |y| (x + 1).step(x + 4, 2) { |wx| b.px[y][wx] = "#ffd86b" if rand.call < 0.45 } }
    end
    # the Congresso Nacional: twin towers, the Senate dome and the Chamber bowl on one platform
    b.paint(82, 60, 138, 65, "#c8ccd8")
    b.paint(82, 60, 138, 60, "#e8ecf4")
    b.paint(82, 65, 138, 65, "#9aa0b0")
    b.paint(105, 26, 109, 59, "#d8dce6")
    b.paint(111, 26, 115, 59, "#d8dce6")
    b.paint(110, 40, 110, 43, "#d8dce6")
    b.paint(109, 26, 109, 59, "#b0b6c8")
    b.paint(115, 26, 115, 59, "#b0b6c8")
    28.step(58, 2) { |y|
      b.paint(105, y, 108, y, "#b0b6c8")
      b.paint(111, y, 114, y, "#b0b6c8")
    }
    (56..59).each do |y|
      half = round(6 * Math.sqrt(1 - ((y - 60) / 4.5)**2))
      b.paint(94 - half, y, 94 + half - 1, y, (y == 56) ? "#ffffff" : "#e8ecf4")
    end
    [[118, 136], [119, 135], [120, 134], [122, 132], [124, 130], [125, 129]].each_with_index do |(x0, x1), i|
      b.paint(x0, 54 + i, x1, 54 + i, i.zero? ? "#c8ccd8" : "#e8ecf4")
    end
    b.paint(119, 55, 135, 55, "#b0b6c8")
    # the reflecting pool and the lawn of the Esplanada
    b.paint(0, 66, 159, 95, "#1e3a2e")
    70.step(95, 5) { |y| b.paint(0, y, 159, y, "#24443a") }
    b.paint(0, 66, 159, 66, "#2a4a3a")
    b.paint(84, 67, 136, 69, "#2a3a6a")
    b.paint(105, 67, 115, 69, "#4a5a8a")
    b.paint(110, 68, 110, 69, "#2a3a6a")

    bg = to_paths(b.px, {
      "#10142c" => "hm-sky1", "#141a34" => "hm-sky2", "#1c2244" => "hm-sky3", "#262c54" => "hm-sky4",
      "#fff1a0" => "hm-star", "#fff4c8" => "hm-moon", "#202848" => "hm-city", "#ffd86b" => "hm-window",
      "#1e3a2e" => "hm-grass", "#24443a" => "hm-grass2", "#2a4a3a" => "hm-grass-edge", "#2a3a6a" => "hm-pool", "#4a5a8a" => "hm-pool2"
    })
    sky = sky_window(id: "home-sky", glass: "M0 0h160v24H0z", width: 160, bars: "", clouds: [[8, 18], [64, 3], [118, 20]])
    sun = '<g class="sun" transform="translate(93 -10)"><path fill="#ffd86a" d="M45 17h5v1h2v2h1v5h-1v2h-2v1h-5v-1h-2v-2h-1v-5h1v-2h2z"/>' \
      '<path fill="#fff4c8" d="M45 19h3v1h-3zM44 20h2v2h-2z"/>' \
      '<path fill="#ffd86a" d="M47 13h1v2h-1zM47 30h1v2h-1zM38 22h2v1h-2zM55 22h2v1h-2zM41 15h1v1h-1zM53 15h1v1h-1zM41 29h1v1h-1zM53 29h1v1h-1z"/></g>'
    glow = '<g class="beam"><circle cx="79" cy="42" r="12" fill="#ffd86a" opacity=".07"/><circle cx="79" cy="42" r="6" fill="#ffd86a" opacity=".08"/>' \
      '<path fill="#ffd86a" opacity=".1" d="M70 72h18v1h2v1h-22v-1h2z"/></g>'

    # The title, in a 5 x 7 pixel font with a drop shadow
    font = {
      "C" => %w[.KKKK K.... K.... K.... K.... K.... .KKKK], "D" => %w[KKKK. K...K K...K K...K K...K K...K KKKK.],
      "E" => %w[KKKKK K.... K.... KKKK. K.... K.... KKKKK], "H" => %w[K...K K...K K...K KKKKK K...K K...K K...K],
      "I" => %w[KKKKK ..K.. ..K.. ..K.. ..K.. ..K.. KKKKK], "O" => %w[.KKK. K...K K...K K...K K...K K...K .KKK.],
      "R" => %w[KKKK. K...K K...K KKKK. K.K.. K..K. K...K], "S" => %w[.KKKK K.... K.... .KKK. ....K ....K KKKK.]
    }
    letters = ->(text, ox, oy) {
      text.each_char.with_index.map do |char, i|
        font.fetch(char, []).each_with_index.map do |row, y|
          row.each_char.with_index.map { |p, x| (p == "K") ? "M#{ox + i * 6 + x} #{oy + y}h1v1h-1z" : "" }.join
        end.join
      end.join
    }
    title = %(<path fill="#1d1626" d="#{letters.call("RICH CODES", 53, 9)}"/><path fill="#f8bb2e" d="#{letters.call("RICH CODES", 52, 8)}"/>)

    # The street lamp is the light switch.
    lamp = '<path fill="#4a4a5a" d="M78 39h1v35h-1zM76 73h5v1h-5z"/><path fill="#3a3a4a" d="M75 36h7v1h1v2h-9v-2h1z"/>' \
      '<path class="lamp-lens" fill="#ffd86a" d="M76 39h5v1h-5z"/>'

    bubble = '<path fill="#1e2022" d="M67 20h25v9h-25zM68 29h4v1h-4zM68 30h3v1h-3zM68 31h2v1h-2z"/>' \
      '<path fill="#fff4e0" d="M68 21h23v7h-23zM69 28h3v1h-3zM69 29h2v1h-2zM69 30h1v1h-1z"/>' +
      ["E aí!", "Ciao!", "Hey!"].each_with_index.map { |word, i|
        %(<text class="greet" x="79.5" y="26.3" text-anchor="middle" fill="#1e2022" font-family="VT323, monospace" font-size="6.25" style="animation-delay: #{-3 * i}s"#{' opacity="0"' if i > 0}>#{word}</text>)
      }.join

    {
      label: "Pixel art of Matheus waving hello and saying E aí!, Hey! and Ciao! in front of the Congresso Nacional in Brasília at night, under the title Rich Codes",
      under: bg + sun + sky + glow,
      over: title + bubble,
      hot: hot(action: "flipLights()", label: "Lights", x: 74, y: 35, w: 10, h: 40, body: lamp, hint: [83, 36]),
      x: 42, y: 28
    }
  end
end
