class RunLengthEncoding

  class << self
    private

    def encode_chars(chars, count = 1)
      case chars
      in [] then ""
      in [char, ^char, *rest] then encode_chars([char, *rest], count + 1)
      in [char, *rest] then encode_run(count, char) + encode_chars(rest)
      end
    end

    def encode_run(count, char)
      case count
      in 1 then char
      else "#{count}#{char}"
      end
    end

    def decode_pairs(pairs)
      case pairs
      in [] then ""
      in [["", char], *rest] then char + decode_pairs(rest)
      in [[count, char], *rest] then char * count.to_i + decode_pairs(rest)
      end
    end
  end

  public

  def self.encode(input)= encode_chars(input.chars)

  def self.decode(input)= decode_pairs(input.scan(/(\d*)(\D)/))

end
