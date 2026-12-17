# frozen_string_literal: true

# Determines whether a phrase contains any repeated characters.
module Isogram
  def self.isogram?(phrase)
    characters = phrase.downcase.delete(' -').chars
    characters.uniq == characters
  end
end
