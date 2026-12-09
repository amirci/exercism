# frozen_string_literal: true

##
# Encodes and decodes text with the affine cipher.
class Affine
  ALPHABET = ('a'..'z').to_a.freeze
  MODULUS = ALPHABET.length

  def initialize(multiplier, increment)
    raise ArgumentError, 'a and alphabet length must be coprime' unless multiplier.gcd(MODULUS) == 1

    @multiplier = multiplier
    @increment = increment
    @multiplier_inverse = (1...MODULUS).find do |candidate|
      (multiplier * candidate) % MODULUS == 1
    end
  end

  def encode(plaintext)
    transform(plaintext) { |index| (@multiplier * index + @increment) % MODULUS }
      .chars
      .each_slice(5)
      .map(&:join)
      .join(' ')
  end

  def decode(ciphertext)
    transform(ciphertext) { |index| (@multiplier_inverse * (index - @increment)) % MODULUS }
  end

  private

  def transform(text, &transform_index)
    text.downcase.gsub(/[^a-z0-9]/, '').chars.map do |char|
      transform_character(char, transform_index)
    end.join
  end

  def transform_character(char, transform_index)
    index = ALPHABET.index(char)
    index ? ALPHABET[transform_index.call(index)] : char
  end
end
