# Reads the pixel size of an image in assets/img, so that figures can reserve
# their space before they load. Without it, lazy images above a heading push
# the heading down after a jump to its anchor.
module ImageSize
  ROOT = File.expand_path("../assets/img", __dir__)

  def image_size(src)
    path = File.join(ROOT, src)

    case File.extname(path)
    when ".webp" then webp_size(File.binread(path, 30))
    when ".svg" then svg_size(File.read(path))
    end
  end

  private

  def webp_size(header)
    case header[12, 4]
    when "VP8X"
      [1 + int24(header, 24), 1 + int24(header, 27)]
    when "VP8L"
      bits = header[21, 4].unpack1("V")
      [(bits & 0x3FFF) + 1, ((bits >> 14) & 0x3FFF) + 1]
    when "VP8 "
      width, height = header[26, 4].unpack("vv")
      [width & 0x3FFF, height & 0x3FFF]
    end
  end

  def int24(bytes, offset)
    (bytes[offset, 3] + "\0").unpack1("V")
  end

  def svg_size(svg)
    view_box = svg[/viewBox="([^"]+)"/, 1]
    view_box&.split&.last(2)&.map { |n| n.to_f.round }
  end
end

Liquid::Template.register_filter(ImageSize)
