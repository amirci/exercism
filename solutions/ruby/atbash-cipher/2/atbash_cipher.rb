# frozen_string_literal: true

# Encodes and decodes text with the Atbash cipher.
class Atbash
  ALPHABET = 'abcdefghijklmnopqrstuvwxyz'
  REVERSED_ALPHABET = ALPHABET.reverse.freeze

  def self.encode(text)
    encoded = normalize(text).tr(ALPHABET, REVERSED_ALPHABET)
    encoded.chars.each_slice(5).map(&:join).join(' ')
  end

  def self.decode(text)
    normalize(text).tr(ALPHABET, REVERSED_ALPHABET)
  end

  def self.normalize(text)
    text.downcase.scan(/[a-z0-9]/).join
  end
  private_class_method :normalize
end
