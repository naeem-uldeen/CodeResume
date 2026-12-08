class BinarySearch

  STEPS = {
    -1 => ->(target:, middle:, right:, **) { search(target:, left: middle + 1, right:) },
    0 => ->(middle:, **) { middle },
    1 => ->(target:, left:, middle:, **) { search(target:, left:, right: middle) }
  }
  private_constant :STEPS

  private

  attr_accessor :numbers

  def initialize(numbers)= self.numbers = numbers

  def search(target:, left: 0, right: numbers.length)
    return if left >= right
    middle = (left + right) / 2
    step = STEPS.fetch(numbers[middle] <=> target)

    instance_exec(target:, left:, middle:, right:, &step)
  end

  public

  def search_for(target) = search(target:)

end

