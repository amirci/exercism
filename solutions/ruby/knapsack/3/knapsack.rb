# frozen_string_literal: true

##
# Knapsack solution
class Knapsack
  attr_reader :max_weight

  def initialize(max_weight)
    @max_weight = max_weight
  end

  def max_value(items)
    values = Array.new(max_weight + 1, 0)
    items.each { |item| update_best_values_for(values, item) }
    values[max_weight]
  end

  private

  def update_best_values_for(values, item)
    max_weight.downto(item.weight) do |weight|
      values[weight] = [values[weight], values[weight - item.weight] + item.value].max
    end
  end
end
