defmodule Knapsack do
  def maximum_value([], _maximum_weight), do: 0
  def maximum_value([%{weight: w} | t], maximum_weight) when w > maximum_weight,
    do: maximum_value(t, maximum_weight)
  def maximum_value([%{weight: w, value: v} | t], maximum_weight),
    do: max(v + maximum_value(t, maximum_weight - w), maximum_value(t, maximum_weight))
end
