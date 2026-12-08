class BinarySearch

  private

  attr_accessor :numbers

  def initialize(numbers)= self.numbers = numbers

  def search(candidates, target, offset)
    middle = candidates.length / 2

    case candidates.drop(middle)
    in []
      nil
    in [value, *right]
      case value <=> target
      when 0 then offset + middle
      when 1 then search(candidates.take(middle), target, offset)
      when -1 then search(right, target, offset + middle + 1)
      end
    end
  end

  public

  def search_for(target)= search(numbers, target, 0)

end
