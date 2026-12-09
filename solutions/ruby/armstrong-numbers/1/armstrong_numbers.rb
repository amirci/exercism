#

##
# Armstrong numbers implementation
module ArmstrongNumbers
  def self.include?(number)
    digits = number.digits
    digits.sum { |digit| digit**digits.length } == number
  end
end
