class Robot
  
  DIRECTIONS = [:north, :east, :south, :west]

  attr_reader :bearing, :coordinates

  def initialize(direction = :north)
    orient(direction)
    @coordinates = [0, 0]
  end

  def orient(direction)
    raise ArgumentError unless DIRECTIONS.include?(direction)

    @bearing = direction
  end

  def turn_right
    @bearing = DIRECTIONS[(DIRECTIONS.index(@bearing) + 1) % 4]
  end

  def turn_left
    @bearing = DIRECTIONS[(DIRECTIONS.index(@bearing) - 1) % 4]
  end

  def at(x, y)
    @coordinates = [x, y]
  end

  def advance
    x, y = @coordinates
    @coordinates = 
      case @bearing
      when :north then [x, y + 1]
      when :east  then [x + 1, y]
      when :south then [x, y - 1]
      when :west  then [x - 1, y]
      end
  end
end

class Simulator
  
  COMMANDS = {
    'L' => :turn_left,
    'R' => :turn_right,
    'A' => :advance
  }

  def instructions(string)
    string.chars.map { |char| COMMANDS.fetch(char) }
  end

  def place(robot, x:, y:, direction:)
    robot.at(x, y)
    robot.orient(direction)
  end

  def evaluate(robot, string)
    instructions(string).each { |cmd| robot.send(cmd) }
  end
end
