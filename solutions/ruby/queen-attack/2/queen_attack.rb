# frozen_string_literal: true

##
# Represents two queens and reports whether they can attack each other.
class Queens
  BOARD_RANGE = (0..7)
  private_constant :BOARD_RANGE

  def initialize(white: nil, black: nil)
    @white = require_valid_position(white)
    @black = require_valid_position(black)
    require_distinct_positions
  end

  def attack?
    return false unless @white && @black

    row_distance = (@white[0] - @black[0]).abs
    column_distance = (@white[1] - @black[1]).abs
    row_distance.zero? || column_distance.zero? || row_distance == column_distance
  end

  private

  def require_valid_position(position)
    return if position.nil?

    raise ArgumentError, "Invalid position #{position.inspect}: must be within 0..7" unless position.all?(BOARD_RANGE)

    position
  end

  def require_distinct_positions
    raise ArgumentError, 'Queens cannot occupy the same square' if @white && @white == @black
  end
end
