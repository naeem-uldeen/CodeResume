class BinarySearch

  private

  attr_accessor :numbers

  def initialize(numbers)
    self.numbers = numbers
  end

  def search(target, left, right)
    return nil if left >= right

    middle = (left + right) / 2
    comparison = numbers[middle] <=> target

    case comparison
    when 0  then middle
    when -1 then search(target, middle + 1, right)
    when 1  then search(target, left, middle)
    end
  end

  public

  def search_for(target)
    search(target, 0, numbers.length)
  end

end
