# frozen_string_literal: true

# Finds a target's index in a sorted list using binary search.
class BinarySearch
  def initialize(numbers)
    @numbers = numbers
  end

  def search_for(target)
    left = 0
    right = @numbers.length

    while left < right
      middle = (left + right) / 2

      comparison = @numbers[middle] <=> target
      return middle if comparison.zero?

      left = middle + 1 if comparison.negative?
      right = middle if comparison.positive?
    end
  end
end
