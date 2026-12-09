# frozen_string_literal: true

class Cipher
  ALPHABET = ('a'..'z').to_a.freeze
  KEY_LENGTH = 100
  KEY_FORMAT = /\A[a-z]+\z/

  attr_reader :key

  def initialize(key = Array.new(KEY_LENGTH) { ALPHABET.sample }.join)
    raise ArgumentError, 'key must contain lowercase letters' unless KEY_FORMAT.match?(key)

    @key = key
  end

  def encode(plaintext)
    transform(plaintext) { |text_index, key_index| (text_index + key_index) % ALPHABET.length }
  end

  def decode(ciphertext)
    transform(ciphertext) { |text_index, key_index| (text_index - key_index) % ALPHABET.length }
  end

  private

  def transform(text)
    text.each_char.with_index.map do |char, index|
      text_index = ALPHABET.index(char)
      key_index = ALPHABET.index(key[index % key.length])
      ALPHABET[yield(text_index, key_index)]
    end.join
  end
end
