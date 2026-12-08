class Knapsack

  attr_accessor :max_weight

  def initialize(max_weight)= self.max_weight = max_weight

  def max_value(items, remaining_capacity = max_weight)
    case items
    in [] then 0
    in [{weight: item_weight}, *other_items] if item_weight > remaining_capacity
      max_value(other_items, remaining_capacity)
    in [{weight: item_weight, value: item_value}, *other_items]
      value_if_packed  = item_value + max_value(other_items, remaining_capacity - item_weight)
      value_if_skipped = max_value(other_items, remaining_capacity)
      [value_if_packed, value_if_skipped].max
    end
  end

end
