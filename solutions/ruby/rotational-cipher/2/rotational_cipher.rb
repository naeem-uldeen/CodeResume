module RotationalCipher

  LOWER_LETTERS = 'abcdefghijklmnopqrstuvwxyz'
  UPPER_LETTERS = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'

  def self.rotate(characters, shift_value)
    characters.chars.each_with_object('') do |character, result|
      is_upper = character.match?(/\p{Upper}/)
      alphabet = is_upper ? UPPER_LETTERS : LOWER_LETTERS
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
