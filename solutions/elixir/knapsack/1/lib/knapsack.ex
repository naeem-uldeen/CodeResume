defmodule Knapsack do
  def maximum_value(items, maximum_weight), do:
    items
    |> fill(maximum_weight, %{0 => 0})
    |> best_value()

  defp fill([], _capacity, states), do: states
  defp fill([item | rest], capacity, states),
    do: fill(rest, capacity, extend(Map.to_list(states), item, capacity, states))

  defp extend([], _item, _capacity, states), do: states
  defp extend([{weight, _value} | rest], %{weight: w} = item, capacity, states)
       when weight + w > capacity, do: extend(rest, item, capacity, states)
  defp extend([{weight, value} | rest], %{weight: w, value: v} = item, capacity, states), do:
    extend(rest, item, capacity, put_best(states, weight + w, value + v))

  defp put_best(states, weight, value), do: Map.update(states, weight, value, &max(&1, value))

  defp best_value(states), do: states |> Map.values() |> highest(0)

  defp highest([], acc), do: acc
  defp highest([value | rest], acc) when value > acc, do: highest(rest, value)
  defp highest([_value | rest], acc), do: highest(rest, acc)
end
