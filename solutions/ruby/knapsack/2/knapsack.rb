class Knapsack

  attr_reader :max_weight

  def initialize(max_weight) = @max_weight = max_weight

  def max_value(items) = best_value(items, max_weight, {})

  private

  def best_value(items, remaining_capacity, memo)
    memo[[items.size, remaining_capacity]] ||= case items
      in [] then 0
      in [{weight: item_weight}, *other_items] if item_weight > remaining_capacity
        best_value(other_items, remaining_capacity, memo)
      in [{weight: item_weight, value: item_value}, *other_items]
        value_if_packed  = item_value + best_value(other_items, remaining_capacity - item_weight, memo)
        value_if_skipped = best_value(other_items, remaining_capacity, memo)
        [value_if_packed, value_if_skipped].max
    end
  end

end
