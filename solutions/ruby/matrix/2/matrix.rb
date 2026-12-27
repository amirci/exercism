# frozen_string_literal: true

# Represents a matrix and provides access to its rows and columns.
class Matrix
  def initialize(matrix_string)
    @rows = matrix_string.lines.map { |line| line.split.map(&:to_i) }
    @columns = @rows.transpose
  end

  def row(number)
    @rows[number - 1]
  end

  def column(number)
    @columns[number - 1]
  end
end
