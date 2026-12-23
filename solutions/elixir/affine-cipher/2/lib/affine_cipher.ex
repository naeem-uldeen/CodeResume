defmodule AffineCipher do

  @alphabet_length ?z - ?a + 1
  @chunk_size 5
  @coprime_error {:error, "a and m must be coprime."}

  def encode(%{a: a, b: b}, message) do
    with :ok <- validate(a) do
      {:ok, do_encode(message, a, b, 0, [])}
    end
  end

  def decode(%{a: a, b: b}, message) do
    with {:ok, mmi_a} <- mmi(a) do
      {:ok, do_decode(message, mmi_a, b, [])}
    end
  end

  defp validate(a), do: validation(coprime?(a, @alphabet_length))

  defp validation(true), do: :ok
  defp validation(false), do: @coprime_error

  defp coprime?(a, b), do: Integer.gcd(a, b) == 1

  defp mmi(a), do: inverse(Integer.extended_gcd(a, @alphabet_length))

  defp inverse({1, x, _y}), do: {:ok, Integer.mod(x, @alphabet_length)}
  defp inverse(_not_coprime), do: @coprime_error

  defp do_encode(<<>>, _a, _b, _count, acc), do: to_text(acc)
  defp do_encode(<<c, rest::binary>>, a, b, count, acc) when c in ?a..?z,
    do: do_encode(rest, a, b, count + 1, push(acc, count, encrypt(c - ?a, a, b)))
  defp do_encode(<<c, rest::binary>>, a, b, count, acc) when c in ?A..?Z,
    do: do_encode(rest, a, b, count + 1, push(acc, count, encrypt(c - ?A, a, b)))
  defp do_encode(<<d, rest::binary>>, a, b, count, acc) when d in ?0..?9,
    do: do_encode(rest, a, b, count + 1, push(acc, count, d))
  defp do_encode(<<_, rest::binary>>, a, b, count, acc), do: do_encode(rest, a, b, count, acc)

  defp do_decode(<<>>, _mmi_a, _b, acc), do: to_text(acc)
  defp do_decode(<<c, rest::binary>>, mmi_a, b, acc) when c in ?a..?z,
    do: do_decode(rest, mmi_a, b, [decrypt(c - ?a, mmi_a, b) | acc])
  defp do_decode(<<d, rest::binary>>, mmi_a, b, acc) when d in ?0..?9,
    do: do_decode(rest, mmi_a, b, [d | acc])
  defp do_decode(<<_, rest::binary>>, mmi_a, b, acc), do: do_decode(rest, mmi_a, b, acc)

  defp encrypt(x, a, b), do: ?a + Integer.mod(a * x + b, @alphabet_length)
  defp decrypt(y, mmi_a, b), do: ?a + Integer.mod(mmi_a * (y - b), @alphabet_length)

  defp push(acc, count, char) when count > 0 and rem(count, @chunk_size) == 0, do: [char, ?\s | acc]
  defp push(acc, _count, char), do: [char | acc]

  defp to_text(acc), do: acc |> Enum.reverse() |> List.to_string()

end
