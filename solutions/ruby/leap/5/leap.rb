class Year

  def self.leap?(year)
    new(year).leap?
  end

  private

  attr_writer :year

  def initialize(year)
    self.year = year
  end

  def divisible_by?(divisor)
    self.%(divisor).zero?
  end

  public

  attr_reader :year

  def leap?
    divisible_by?(4) and not divisible_by?(100) or
      divisible_by?(400)
  end

  def %(other)
    year % other
  end

  def to_i
    year.to_i
  end

  def to_f
    year.to_f
  end

  def to_s
    year.to_s
  end

end


if $PROGRAM_NAME == __FILE__

  def is_or_not condition
    condition ? 'is' : 'is not'
  end

  (1995.upto(2005).to_a.prepend 1900).each do |year|
    puts "#{year} #{is_or_not Year.leap?(year)} a leap year."
  end

end
