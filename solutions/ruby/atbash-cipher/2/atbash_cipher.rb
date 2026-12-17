class Atbash

  ALPHABET = ('a'..'z').to_a.join
  CHUNK_SIZE = /.{1,5}/
  ALPHANUMERIC = /[a-z0-9]/

  class << self
    def encode(text)
      atbash(text).scan(CHUNK_SIZE).join(' ')
    end

    def decode(text)
      atbash(text)
    end

    private

    def atbash(text)
      normalize(text).tr(ALPHABET, ALPHABET.reverse)
    end

    def normalize(text)
      text.downcase.scan(ALPHANUMERIC).join
    end
  end

end
