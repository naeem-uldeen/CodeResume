module RotationalCipher

  ALPHABET = {
    English: {
      lower: ('a'..'z').to_a,
      upper: ('A'..'Z').to_a
    }
  }
  def self.rotate(characters, shift_value)
    characters.chars.each_with_object(String.new) do |character, result|
      casing = character.match?(/\p{Upper}/) ? :upper : :lower
      alphabet = ALPHABET[:English][casing]
      offset = alphabet.index(character)

      if offset
        encryption_value = (offset + shift_value) % alphabet.size
        result << alphabet[encryption_value]
      else
        result << character
      end
    end
  end

end
