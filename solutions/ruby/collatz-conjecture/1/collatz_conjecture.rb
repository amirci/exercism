module CollatzConjecture
  def self.steps(number)
    raise ArgumentError, "number must be positive" unless number.positive?

    steps = 0
    until number == 1
      number = number.even? ? number / 2 : 3 * number + 1
      steps += 1
    end
    steps
  end
end
