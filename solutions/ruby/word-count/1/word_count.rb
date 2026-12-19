class Phrase
  WORD_PATTERN = /[a-z0-9]+(?:'[a-z0-9]+)?/

  def initialize(phrase)
    @words = phrase.downcase.scan(WORD_PATTERN)
  end

  def word_count
    @words.tally
  end
end
