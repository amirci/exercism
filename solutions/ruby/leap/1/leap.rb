# frozen_string_literal: true

##
# Year class with leap implementation
#
class Year
  def self.leap?(year)
    divisible_by = ->(n) { (year % n).zero? }

    divisible_by.call(4) && (!divisible_by.call(100) || divisible_by.call(400))
  end
end
