module CollatzConjecture
  def self.steps(number)
    raise ArgumentError, "number must be positive" unless number.positive?

    Enumerator.produce(number, &method(:next_value))
      .take_while { |n| n != 1 }
      .count
  end

  def self.next_value(current)
    current.even? ? current / 2 : 3 * current + 1
  end

  private_class_method :next_value
end
