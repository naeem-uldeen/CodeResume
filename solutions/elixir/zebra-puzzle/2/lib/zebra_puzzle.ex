defmodule ZebraPuzzle do
  import Bitwise

  @colors [:red, :green, :ivory, :yellow, :blue]
  @nationalities [:english, :spaniard, :ukrainian, :norwegian, :japanese]
  @pets [:dog, :snails, :fox, :horse, :zebra]
  @drinks [:coffee, :tea, :milk, :orange_juice, :water]
  @smokes [:old_gold, :kools, :chesterfields, :lucky_strike, :parliaments]

  # a house is one bit: 0b00001 is the leftmost, 0b10000 the rightmost
  @houses [1, 2, 4, 8, 16]
  @first 1
  @middle 4

  # finds the one rule-compliant solution as [{color, nationality, pet, drink, smoke}] of length 5
  defp solution() do
    # every way of giving five values their houses, listed in the order of the values above
    placements = permutations(@houses)

    for(
      [english, spaniard, ukrainian, norwegian, japanese] = nationalities <- placements,
      norwegian == @first, # 10

      [red, green, ivory, yellow, blue] = colors <- placements,
      next_to?(norwegian, blue), # 15
      same_house?(english, red), # 2
      right_of?(green, ivory), # 6

      [coffee, tea, milk, orange_juice, _water] = drinks <- placements,
      milk == @middle, # 9
      same_house?(green, coffee), # 4
      same_house?(ukrainian, tea), # 5

      [old_gold, kools, chesterfields, lucky_strike, parliaments] = smokes <- placements,
      same_house?(yellow, kools), # 8
      same_house?(lucky_strike, orange_juice), # 13
      same_house?(japanese, parliaments), # 14

      [dog, snails, fox, horse, _zebra] = pets <- placements,
      same_house?(spaniard, dog), # 3
      same_house?(old_gold, snails), # 7
      next_to?(chesterfields, fox), # 11
      next_to?(kools, horse), # 12

      do:
        List.zip([
          in_house_order(@colors, colors),
          in_house_order(@nationalities, nationalities),
          in_house_order(@pets, pets),
          in_house_order(@drinks, drinks),
          in_house_order(@smokes, smokes)
        ])
    )
    |> then(fn [single_solution] -> single_solution end)
  end

  defp in_house_order(values, houses),
    do: houses |> Enum.zip(values) |> Enum.sort() |> Enum.map(fn {_house, value} -> value end)

  # domain language

  defp same_house?(one, other), do: one == other

  defp next_to?(one, other), do: one == other <<< 1 or other == one <<< 1

  defp right_of?(one, other), do: one == other <<< 1

  # permutations: each new item is inserted at every position of every permutation so far

  defp permutations(items), do: permutations(items, [[]])

  defp permutations([], acc), do: acc

  defp permutations([item | rest], acc),
    do: permutations(rest, Enum.flat_map(acc, &insertions(&1, item, [], [])))

  defp insertions([], item, before, acc), do: [Enum.reverse(before, [item]) | acc]

  defp insertions([head | tail] = remaining, item, before, acc),
    do: insertions(tail, item, [head | before], [Enum.reverse(before, [item | remaining]) | acc])

  # public API

  @doc """
  Determine who drinks the water
  """
  @spec drinks_water() :: atom
  def drinks_water(),
    do:
      solution()
      |> Enum.find_value(fn
        {_color, nationality, _pet, :water, _smoke} -> nationality
        _ -> nil
      end)

  @doc """
  Determine who owns the zebra
  """
  @spec owns_zebra() :: atom
  def owns_zebra(),
    do:
      solution()
      |> Enum.find_value(fn
        {_color, nationality, :zebra, _drink, _smoke} -> nationality
        _ -> nil
      end)
end