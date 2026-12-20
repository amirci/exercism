# frozen_string_literal: true

# Calculates the number of differing positions between equal-length DNA strands.
module Hamming
  def self.compute(first, second)
    raise ArgumentError, 'Strand lengths must be equal' unless first.length == second.length

    first.chars.zip(second.chars).count { |left, right| left != right }
  end
end
