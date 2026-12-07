class Squares

  attr_reader :number

  def initialize(number)= @number = number

  def square_of_sum()= (number * (number + 1) / 2)**2

  def sum_of_squares()= number * (number + 1) * (2 * number + 1) / 6

  def difference()= square_of_sum - sum_of_squares

end
