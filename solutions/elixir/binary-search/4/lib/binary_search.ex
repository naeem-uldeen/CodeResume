defmodule BinarySearch do

  def search(numbers, target) when is_tuple(numbers), do: search(numbers, target, 0, tuple_size(numbers) - 1)

  defp search(_numbers, _target, lo, hi) when lo > hi, do: :not_found
  defp search(numbers, target, lo, hi) do
    mid = div(lo + hi, 2)
    narrow(elem(numbers, mid), numbers, target, lo, hi, mid)
  end

  defp narrow(value, _numbers, target, _lo, _hi, mid) when value == target, do: {:ok, mid}
  defp narrow(value, numbers, target, _lo, hi, mid) when value < target, do: search(numbers, target, mid + 1, hi)
  defp narrow(_value, numbers, target, lo, _hi, mid), do: search(numbers, target, lo, mid - 1)

end
