defmodule GameOfLife do
  @spec tick(matrix :: list(list(0 | 1))) :: list(list(0 | 1))
  def tick([]), do: []
  def tick([first | _] = matrix) do
    dead_row = List.duplicate(0, length(first))
    [dead_row | matrix]
    |> Enum.concat([dead_row])
    |> Enum.chunk_every(3, 1, :discard)
    |> Enum.map(&next_3row/1)
  end

  defp next_3row([[], [], []]), do: []
  defp next_3row([[a | above], [r | row], [b | below]]) do
    next_3row([above, row, below], 0, a + r + b, r, [])
  end

  defp next_3row([[], [], []], left_sum, own_sum, cell, acc) do
    alive_neighbors_count = left_sum + own_sum - cell
    Enum.reverse([next(cell, alive_neighbors_count) | acc])
  end
  defp next_3row([[a | above], [r | row], [b | below]], left_sum, own_sum, cell, acc) do
    right_sum = a + r + b
    alive_neighbors_count = left_sum + own_sum - cell + right_sum
    next_3row([above, row, below], own_sum, right_sum, r, [next(cell, alive_neighbors_count) | acc])
  end

  defp next(1, 2), do: 1
  defp next(_cell, 3), do: 1
  defp next(_cell, _neighbors), do: 0
end
