# frozen_string_literal: true

# Rotates alphabetic characters by the given shift amount.
class RotationalCipher
  LOWERCASE = ('a'..'z').to_a.freeze
  UPPERCASE = ('A'..'Z').to_a.freeze

  def self.rotate(text, shift)
    source = LOWERCASE + UPPERCASE
    target = LOWERCASE.rotate(shift) + UPPERCASE.rotate(shift)
    text.tr(source.join, target.join)
  end
end
