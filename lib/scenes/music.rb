module Scenes
  def music(_data)
    # ---------- Rehearsal room at night, 160 x 96 ----------
    b = Grid.new(160, 96, "#2a1e30")
    # acoustic foam on the wall, in rows of ridges
    2.step(71, 8) { |y| 0.step(159, 8) { |x| [1, 3, 5].each { |i| b.paint(x + 1, y + i, x + 6, y + i, "#34263c") } } }
    # window with the night sky
    b.paint(6, 10, 36, 46, "#4a3a4a")
    b.paint(8, 12, 34, 44, "#141a34")
    [[11, 15], [27, 14], [16, 22], [31, 24], [12, 36], [25, 39]].each { |x, y| b.px[y][x] = "#fff1a0" }
    [[20, 17], [9, 28], [29, 33], [18, 41]].each { |x, y| b.px[y][x] = "#c8d0ff" }
    b.paint(4, 46, 38, 48, "#5a4a5a")
    # wooden stage floor
    b.paint(0, 74, 159, 95, "#5a3a2a")
    77.step(95, 4) { |y| b.paint(0, y, 159, y, "#4a2e20") }
    74.step(95, 4) { |y| 6.step(159, 28) { |x| b.paint(x, y, x, y + 3, "#4a2e20") } }
    b.paint(0, 74, 159, 74, "#7a5038")
    # a rug under the player
    b.paint(30, 82, 84, 91, "#6a2a3a")
    b.paint(32, 83, 82, 90, "#8a3a4a")
    b.paint(34, 85, 80, 85, "#f2c14e")
    b.paint(34, 88, 80, 88, "#f2c14e")
    # the drum kit: cymbals, a tom, a snare and the bass drum
    b.paint(92, 28, 92, 73, "#8a8a9a")
    b.paint(84, 27, 100, 27, "#e0b84a")
    b.paint(87, 26, 97, 26, "#f2d06a")
    b.paint(114, 36, 114, 73, "#8a8a9a")
    b.paint(107, 35, 119, 35, "#e0b84a")
    b.paint(110, 34, 118, 34, "#f2d06a")
    b.paint(96, 38, 108, 44, "#c83a4a")
    b.paint(96, 38, 108, 38, "#efe6cf")
    b.paint(96, 44, 108, 44, "#8a2230")
    b.paint(78, 56, 88, 61, "#c83a4a")
    b.paint(78, 56, 88, 56, "#efe6cf")
    b.paint(78, 61, 88, 61, "#8a2230")
    b.paint(83, 62, 83, 73, "#8a8a9a")
    # a mic stand next to the amp
    b.paint(122, 40, 122, 73, "#8a8a9a")
    b.paint(119, 73, 125, 73, "#5a5a6a")
    b.paint(120, 36, 124, 39, "#3a3a4a")
    b.paint(121, 35, 123, 35, "#5a5a6a")
    b.paint(121, 37, 123, 37, "#8a8a9a")
    # the amp: a cabinet with a grille, a speaker cone and a control panel
    b.paint(128, 48, 150, 73, "#1d1a22")
    b.paint(128, 48, 150, 48, "#3a3440")
    b.paint(130, 50, 148, 54, "#c8b080")
    b.paint(130, 54, 148, 54, "#a08a60")
    [134, 138, 142].each { |x| b.paint(x, 51, x + 1, 52, "#1d1a22") }
    b.paint(130, 56, 148, 71, "#3a3440")
    57.step(70, 2) { |y| (131 + ((y % 4 == 1) ? 1 : 0)).step(147, 2) { |x| b.px[y][x] = "#2e2a34" } }
    b.paint(127, 72, 151, 73, "#141218")
    bg = to_paths(b.px, {
      "#2a1e30" => "mu-wall", "#34263c" => "mu-foam", "#141a34" => "gm-sky", "#fff1a0" => "gm-star", "#c8d0ff" => "gm-star2",
      "#5a3a2a" => "mu-floor", "#4a2e20" => "mu-floor-line", "#7a5038" => "mu-floor-edge"
    })

    window = sky_window(
      id: "music-sky", glass: "M8 12h27v33H8z", width: 30,
      bars: '<path fill="#4a3a4a" d="M20 12h2v33h-2zM8 27h27v2H8z"/>',
      clouds: [[6, 15], [18, 32]]
    )
    glow = '<g class="beam"><circle cx="60" cy="50" r="26" fill="#ff7ab0" opacity=".05"/><circle cx="96" cy="62" r="16" fill="#ffd86a" opacity=".05"/></g>'
    # notes float up from the guitar
    note = ->(x, y) { %(<path d="M#{x} #{y}h1v4h-1zM#{x - 2} #{y + 3}h2v2h-2zM#{x + 1} #{y}h2v1h-2z"/>) }
    notes = %(<g fill="#ffd86a"><g class="float">#{note.call(36, 56)}</g><g class="float float2">#{note.call(40, 38)}</g><g class="float">#{note.call(78, 30)}</g></g>)

    # A poster of the live album: the red neon sign of the Black Sheep bar.
    font = {
      "A" => %w[.K. K.K KKK K.K K.K], "B" => %w[KK. K.K KK. K.K KK.], "C" => %w[.KK K.. K.. K.. .KK],
      "E" => %w[KKK K.. KK. K.. KKK], "H" => %w[K.K K.K KKK K.K K.K], "K" => %w[K.K K.K KK. K.K K.K],
      "L" => %w[K.. K.. K.. K.. KKK], "P" => %w[KK. K.K KK. K.. K..], "S" => %w[.KK K.. .K. ..K KK.]
    }
    word = ->(text) { (0...5).map { |y| text.chars.map { |c| font.fetch(c)[y] }.join(".") } }
    poster = '<path fill="#1d1626" d="M44 7h23v17h-23z"/><path fill="#2e2a34" d="M45 8h21v15h-21z"/>' \
      '<circle cx="55" cy="15" r="8" fill="#ff3a3a" opacity=".15"/>' +
      pixels(word.call("BLACK"), 46, 9, {"K" => "#ff4a4a"}) + pixels(word.call("SHEEP"), 46, 16, {"K" => "#ff4a4a"})

    # Favourite albums, framed on the wall, at 12 x 12.
    cover = ->(x, y, rows, colors) { %(<path fill="#1d1626" d="M#{x} #{y}h14v14h-14z"/>) + pixels(rows, x + 1, y + 1, colors) }
    in_utero = cover.call(71, 8, %w[
      BBBBBBBBBBBB
      BBBBBSSBBBBB
      BWBBBSRBBBWB
      WWWBSSSSBWWW
      WTWWRSSRWWTW
      BWTWRRRRWTWB
      BBWTSSSSTWBB
      BBBSRSSRSBBB
      BBSBSRRSBSBB
      BBBBSBBSBBBB
      BBBBSBBSBBBB
      BBBBRBBRBBBB
    ], {"B" => "#d4bfa1", "W" => "#f5e9d2", "T" => "#b29b7b", "S" => "#ce9672", "R" => "#994638"})
    frogstomp = cover.call(89, 8, %w[
      WWWWWWWWWWWW
      WKKKKKKWWWWW
      WWWWWWWWWWWW
      WWWWWWWYKKWW
      WWWYKKGGWKWW
      WWGWKGYGGDWW
      WDGGGGGGGGDW
      WGDYYYYYYGDG
      YGDDGGGGDGGW
      WYYGWWWWGYYW
      WWWWWWWWWWWW
      WWWWWWWKKKKW
    ], {"W" => "#ffffff", "K" => "#172216", "Y" => "#b5ca39", "G" => "#638f28", "D" => "#315b25"})
    colour_and_shape = cover.call(107, 8, %w[
      BBHMDBBHBBBB
      BBMDLLHMMBBB
      BBBLBBLDDBBB
      BHMLLLBLBBBB
      BMDLHBBLBBBB
      BLRLDRLLBBBB
      BRRLRRRLRBRB
      BRBRRRRRRRRR
      BHLLBLLBBBBB
      BDLLLBLBBBBB
      BBLLLHMBBBBB
      BBHMMDDBBBBB
    ], {"B" => "#0a3159", "H" => "#a8aaac", "M" => "#777b7f", "D" => "#474d56", "L" => "#657688", "R" => "#c72a30"})
    californication = cover.call(125, 8, %w[
      BBBBBBBBBBBB
      BBCCBBBBCCBB
      BCCWCCCCCCCB
      CCCWWWCCCWWC
      DDCCCCCCCCDD
      DDDDSSSSDDDD
      SSSRROORRSSS
      SSRROROORRSS
      SRROOROOOORS
      RRORRROOYYOR
      RORROOOYYORR
      DDDDDDDDDDDD
    ], {"B" => "#093ba0", "C" => "#387ec9", "W" => "#a4c8e8", "D" => "#79553b", "S" => "#ecd3a0", "R" => "#c83309", "O" => "#f36c08", "Y" => "#ffb52b"})
    albums = colour_and_shape + in_utero + frogstomp + californication

    drum = %(<path fill="#c83a4a" d="#{pixel_ellipse(103, 60, 15.5, 14.5)}"/><path fill="#8a2230" d="#{pixel_ellipse(103, 60, 14.5, 13.5, true)}"/>) +
      %(<path fill="#efe6cf" d="#{pixel_ellipse(103, 60, 13.5, 12.5)}"/>)
    amp = '<g transform="translate(48 0)">' \
      '<path fill="#ff4a5a" d="M97 51h2v2h-2z"/>' +
      %(<path fill="#1d1a22" d="#{pixel_ellipse(91.5, 64, 7.2, 7)}"/><path fill="#3a3440" d="#{pixel_ellipse(91.5, 64, 6.2, 6)}"/>) +
      %(<path fill="#4a4452" d="#{pixel_ellipse(91.5, 64, 5.3, 4.9)}"/><path fill="#5a5462" d="#{pixel_ellipse(91.5, 64, 5.3, 4.9, true)}"/>) +
      %(<path fill="#2a2630" d="#{pixel_ellipse(91.5, 64, 2.2, 2)}"/></g>)

    # The light switch on the wall: the toggle is down at night and up in the day.
    light_switch = '<path fill="#efe6cf" d="M40 44h5v7h-5z"/><path fill="#c8bca0" d="M44 44h1v7h-1zM40 50h5v1h-5z"/><path fill="#3a3440" d="M42 46h1v3h-1z"/>' \
      '<path class="powered" fill="#8a8a9a" d="M42 48h1v1h-1z"/><path class="unpowered" fill="#8a8a9a" d="M42 46h1v1h-1z"/>'

    hotspots =
      hot(href: "#instagram", label: "Mixine", note: "My band", x: 127, y: 48, w: 25, h: 26, body: amp, hint: [150, 49]) +
      hot(href: "#bandcamp", label: "Ao Vivo no Black Sheep", note: "Our live album", x: 44, y: 7, w: 23, h: 17, body: poster, below: true, hint: [66, 8]) +
      hot(action: "flipLights()", label: "Lights", x: 40, y: 44, w: 5, h: 7, body: light_switch, hint: [45, 44])

    {
      label: "Pixel art of Matheus playing an electric guitar in a rehearsal room at night, next to an amp, a mic stand and a drum kit, under a poster of the band's live album",
      under: bg + window + albums + glow + drum,
      over: notes,
      hot: hotspots,
      x: 46, y: 28
    }
  end
end
