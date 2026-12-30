module RotationalCipher

  ALPHABET = {
    English: {
      lower: ('a'..'z').to_a,
      upper: ('A'..'Z').to_a
    }
  }

  def self.rotate(characters, shift_value)
    characters.chars.each_with_object(String.new) do |character, result|
      is_upper = character.match?(/\p{Upper}/)
      alphabet = is_upper ? ALPHABET[:English][:upper] : ALPHABET[:English][:lower]
      current_value = alphabet.index(character)

      if current_value.nil?
        result << character
      else
        encryption_value = (current_value + shift_value) % alphabet.size
        result << alphabet[encryption_value]
      end
    end
  end

end
