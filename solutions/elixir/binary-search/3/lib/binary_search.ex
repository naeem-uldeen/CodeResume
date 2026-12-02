defmodule BinarySearch do
  
  def search(numbers, target) when is_tuple(numbers), do: search(numbers, target, 0, tuple_size(numbers) - 1)

  defp search(_numbers, _target, lo, hi) when lo > hi, do: :not_found
  defp search(numbers, target, lo, hi), do: check_mid(numbers, target, lo, hi, div(lo + hi, 2))

  defp check_mid(numbers, target, lo, hi, mid), do: narrow(compare(target, elem(numbers, mid)), numbers, target, lo, hi, mid)

  defp narrow(:eq, _numbers, _target, _lo, _hi, mid), do: {:ok, mid}
  defp narrow(:gt, numbers, target, _lo, hi, mid), do: search(numbers, target, mid + 1, hi)
  defp narrow(:lt, numbers, target, lo, _hi, mid), do: search(numbers, target, lo, mid - 1)

  defp compare(a, b) when a == b, do: :eq
  defp compare(a, b) when a > b, do: :gt
  defp compare(_a, _b), do: :lt
  
end
