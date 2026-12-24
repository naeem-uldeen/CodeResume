module Year
  def self.leap?(year)
    divisible_by = ->(divisor) { (year % divisor).zero? }

    (divisible_by.(4) and not divisible_by.(100)) or divisible_by.(400)
  end
end
