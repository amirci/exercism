# frozen_string_literal: true

# Represents a matrix and provides access to its rows and columns.
class Matrix
  def initialize(matrix_string)
    @rows = matrix_string.lines.map { |line| line.split.map(&:to_i) }
  end

  def row(number)
    @rows[number - 1]
  end

  def column(number)
    @rows.map { |row| row[number - 1] }
  end
end
