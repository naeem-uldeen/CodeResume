class Series
  def initialize(numbers)
    raise ArgumentError if numbers.match?(/[^0-9]/)

    @numbers = numbers
    @series = numbers.chars.map(&:to_i)
  end

  def largest_product(span)
    raise ArgumentError if span > @series.length

    @series.each_cons(span).map { |window| window.reduce(1, :*) }.max
  end
end
