class Queens

  BOARD_RANGE = (0..7)
  private_constant :BOARD_RANGE

  private

  attr_reader :white, :black

  def initialize(white: nil, black: nil)
    @white = validate_position(white)
    @black = validate_position(black)
    raise ArgumentError,
    'Queens cannot occupy the same square' if white == black
  end

  def validate_position(position)
    case position
    in nil then nil
    in [Integer, Integer] if position.all?(BOARD_RANGE) then position
    else raise ArgumentError,
      "Invalid position #{position.inspect}: must be within 0..7"
    end
  end

  public

  def attack?
    rows, columns = white.zip(black).map { |a, b| (a - b).abs }
    rows.zero? or columns.zero? or rows == columns
  end

end
