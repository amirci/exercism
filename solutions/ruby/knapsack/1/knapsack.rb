# frozen_string_literal: true

##
# Knapsack solution
class Knapsack
  attr_reader :max_weight

  def initialize(max_weight)
    @max_weight = max_weight
  end

  def max_value(items)
    n = items.length
    dp = Array.new(n + 1) { Array.new(max_weight + 1, 0) }

    (1..n).each do |i|
      (0..max_weight).each do |w|
        previous = dp[i - 1][w]
        item = items[i - 1]
        dp[i][w] = if item.weight <= w
                     [previous, dp[i - 1][w - item.weight] + item.value].max
                   else
                     previous
                   end
      end
    end

    dp[n][max_weight]
  end
end
