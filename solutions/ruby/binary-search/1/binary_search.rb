# frozen_string_literal: true

class BinarySearch
  def initialize(numbers)
    @numbers = numbers
  end

  def search_for(target)
    left = 0
    right = @numbers.length

    while left < right
      middle = (left + right) / 2

      case @numbers[middle] <=> target
      when -1 then left = middle + 1
      when 0 then return middle
      when 1 then right = middle
      end
    end

    nil
  end
end
