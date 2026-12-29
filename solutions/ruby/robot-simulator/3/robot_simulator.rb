class Robot

  MOVES = {
    north: [0, 1],
    east:  [1, 0],
    south: [0, -1],
    west:  [-1, 0]
  }.transform_values(&:freeze).freeze

  DIRECTIONS = MOVES.keys.freeze
  private_constant :MOVES, :DIRECTIONS

  attr_reader :bearing, :coordinates

  def initialize(direction = :north)
    orient(direction)
    at(0, 0)
  end

  def orient(direction)
    unless DIRECTIONS.include?(direction)
      raise ArgumentError, "invalid direction: #{direction.inspect}"
    end

    @bearing = direction
  end

  def turn_right()= turn(1)
  def turn_left() = turn(-1)
  def at(x, y)= @coordinates = [x, y].freeze

  def advance
    x, y = @coordinates
    dx, dy = MOVES[@bearing]
    at(x + dx, y + dy)
  end

  private

  def turn(step)
    @bearing = DIRECTIONS[(DIRECTIONS.index(@bearing) + step) % DIRECTIONS.size]
  end
end

class Simulator

  COMMANDS = {
    'L' => :turn_left,
    'R' => :turn_right,
    'A' => :advance
  }.freeze
  private_constant :COMMANDS

  def instructions(string)
    string.chars.map { |char| COMMANDS.fetch(char) }
  end

  def place(robot, x:, y:, direction:)
    robot.orient(direction)
    robot.at(x, y)
  end

  def evaluate(robot, string)
    instructions(string).each { |cmd| robot.public_send(cmd) }
  end
end
