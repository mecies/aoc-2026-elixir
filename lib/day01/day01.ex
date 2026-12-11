defmodule Day01 do
  def part1(input) do
    lines = String.split(input, "\n", trim: true)

    counts =
      Enum.reduce(lines, %{}, fn line, acc ->
        Map.update(acc, line, 1, fn n -> n + 1 end)
      end)

    top3 =
      Enum.reduce(counts, [], fn pair, best ->
        [pair | best]
        |> Enum.sort_by(fn {_key, count} -> count end, :asc)
        |> Enum.take(3)
      end)

    product =
      top3
      |> Enum.map(fn {key, _count} -> String.to_integer(key) end)
      |> Enum.product()

    IO.inspect(product)
  end

  def part2(_input) do
    :todo
  end
end
