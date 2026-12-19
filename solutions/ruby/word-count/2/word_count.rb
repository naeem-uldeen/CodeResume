class Phrase
  # Regular expression for matching words with optional contractions
  # \b               - Match word boundary
  # [a-z\d]+         - Match one or more alphanumeric characters (word stem)
  # (?:'[a-z\d]+)?   - Optional non-capturing group for contractions:
  # '                - Match an apostrophe
  # [a-z\d]+         - Match one or more alphanumeric characters (contracted)
  # \b               - Match ending word boundary
  WORD_PATTERN = /\b[a-z\d]+(?:'[a-z\d]+)?\b/
  private_constant :WORD_PATTERN

  private

  attr_reader :phrase

  def initialize phrase
    @phrase = phrase
      .downcase
      .scan WORD_PATTERN
  end

  public

  def word_count()= phrase.tally

end
