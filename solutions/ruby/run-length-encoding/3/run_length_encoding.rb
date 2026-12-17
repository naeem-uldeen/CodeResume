class RunLengthEncoding

  class << self
    private

    def encode_chars(chars)
      chars
        .chunk(&:itself)
        .map { |char, run| encode_run(run.size, char) }
        .join
    end

    def encode_run(count, char)
      case count
      in 1 then char
      else "#{count}#{char}"
      end
    end

    def decode_pairs(pairs)
      pairs.map { |pair| decode_pair(pair) }.join
    end

    def decode_pair(pair)
      case pair
      in ["", char] then char
      in [count, char] then char * count.to_i
      end
    end
  end

  public

  def self.encode(input)= encode_chars(input.chars)

  def self.decode(input)= decode_pairs(input.scan(/(\d*)(\D)/))

end
