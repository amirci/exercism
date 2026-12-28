# frozen_string_literal: true

##
# Encodes and decodes text with the Atbash cipher.
#
module Atbash
  ALPHABET = ('a'..'z').to_a.join.freeze
  REVERSED = ALPHABET.reverse.freeze

  def self.encode(text) = normalize(text).tr(ALPHABET, REVERSED).scan(/.{1,5}/).join(' ')

  def self.decode(text) = normalize(text).tr(ALPHABET, REVERSED)

  def self.normalize(text) = text.downcase.scan(/[a-z\d]/).join
  private_class_method :normalize
end
