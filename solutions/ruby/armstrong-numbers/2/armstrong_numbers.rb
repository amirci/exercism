# frozen_string_literal: true

# Armstrong numbers implementation
module ArmstrongNumbers
  def self.include?(number)
    digits = number.digits
    digit_power_sum(digits) == number
  end

  def self.digit_power_sum(digits)
    digits.sum { |digit| digit**digits.length }
  end
end
