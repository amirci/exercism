class Anagram
  def initialize(subject)
    @original = subject.downcase
    @signature = @original.chars.sort
  end

  def match(candidates)
    candidates.filter do |candidate|
      normalized = candidate.downcase
      normalized != @original && normalized.chars.sort == @signature
    end
  end
end
