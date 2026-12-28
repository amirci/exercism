# frozen_string_literal: true

##
# Robot implementation
#
class Robot
  DIRECTIONS = %i[north east south west].freeze
  DIRECTION_OFFSETS = {
    north: [0, 1].freeze,
    east: [1, 0].freeze,
    south: [0, -1].freeze,
    west: [-1, 0].freeze
  }.freeze

  attr_reader :bearing, :coordinates

  def initialize(direction = :north)
    orient(direction)
    @coordinates = [0, 0]
  end

  def orient(direction)
    raise ArgumentError unless DIRECTIONS.include?(direction)

    @bearing = direction
  end

  def turn_right = turn(1)

  def turn_left = turn(-1)

  def turn(steps)
    @bearing = DIRECTIONS[(DIRECTIONS.index(bearing) + steps) % DIRECTIONS.length]
  end

  def at(x_coordinate, y_coordinate)
    @coordinates = [x_coordinate, y_coordinate]
  end

  def advance
    x, y = coordinates
    x_offset, y_offset = DIRECTION_OFFSETS.fetch(bearing)
    @coordinates = [x + x_offset, y + y_offset]
  end
end

##
# Applies movement instructions to robots.
class Simulator
  COMMANDS = {
    'L' => :turn_left,
    'R' => :turn_right,
    'A' => :advance
  }.freeze
  private_constant :COMMANDS

  def instructions(string)
    string.chars.map { |character| COMMANDS.fetch(character) }
  end

  def place(robot, direction:, **coordinates)
    robot.at(coordinates.fetch(:x), coordinates.fetch(:y))
    robot.orient(direction)
  end

  def evaluate(robot, string)
    instructions(string).each { |command| robot.public_send(command) }
  end
end
