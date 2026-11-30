module ArmstrongNumbers
  def self.armstrong_number?(input : Number) : Bool
    return false if input < 0
    digits = extract_digits(input, [] of Int32)
    digit_count = count_digits(input, 0)

    input == armstrong_sum(digits, digit_count, 0, 0_i64)
  end

  private def self.count_digits(remaining : Int, digit_count : Int32) : Int32
    case remaining
      when 0..9 then digit_count + 1
      else count_digits(remaining // 10, digit_count + 1)
    end
  end

  private def self.extract_digits(
    remaining : Int,
    collected_digits : Array(Int32)
  ) : Array(Int32)
    case remaining
      when 0..9 then [remaining.to_i32] + collected_digits
      else extract_digits(remaining // 10, [(remaining % 10).to_i32] + collected_digits)
    end
  end

  private def self.armstrong_sum(
    digits : Array(Int32),
    digit_count : Int32,
    position : Int32,
    running_sum : Int64
  ) : Int64
    case position
      when digits.size then running_sum
      else armstrong_sum(
        digits,
        digit_count,
        position + 1,
        running_sum + digits[position].to_i64 ** digit_count
      )
    end
  end
end
