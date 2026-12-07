class Anagram
  def initialize(subject)
    @original = subject.downcase
    @signature = @original.chars.sort
  end

  def match(candidates)
    candidates.filter(&method(:anagram?))
  end

  private

  def anagram?(candidate)
    normalized = candidate.downcase
    normalized != @original && normalized.chars.sort == @signature
  end
end
