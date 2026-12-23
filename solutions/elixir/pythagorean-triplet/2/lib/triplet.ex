defmodule Triplet do
  defguardp is_fractional_b(sum, a) when rem(sum * (sum - 2 * a), 2 * (sum - a)) != 0

  def sum(triplet), do: Enum.sum(triplet)
  def product(triplet), do: Enum.product(triplet)
  def pythagorean?([a, b, c]), do: (a * a) + (b * b) == c * c

  def generate(sum), do: do_generate(1, div(sum - 3, 3), sum, [])

  defp do_generate(a, max_a, _sum, acc) when a > max_a, do: Enum.reverse(acc)
  defp do_generate(a, max_a, sum, acc) when is_fractional_b(sum, a), do: do_generate(a + 1, max_a, sum, acc)
  defp do_generate(a, max_a, sum, acc) do
    b = div(sum * (sum - 2 * a), 2 * (sum - a))
    triplet = [a, b, sum - a - b]
    new_acc = if a < b and pythagorean?(triplet), do: [triplet | acc], else: acc
    do_generate(a + 1, max_a, sum, new_acc)
  end
end
