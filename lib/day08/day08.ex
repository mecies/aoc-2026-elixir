defmodule Day08 do
  defp extend(string, _n, needed) when byte_size(string) >= needed, do: string

  defp extend(string, n, needed) do
    reversed = string |> String.slice(n - 1, n) |> String.reverse()
    new_string = string <> reversed
    extend(new_string, n + 1, needed)
  end

  def part1(input) do
    [seed | numbers] =
      input
      |> String.split("\n", trim: true)
      |> Enum.map(fn line -> line |> String.split(": ") |> List.last() end)

    [start, len] = Enum.map(numbers, &String.to_integer/1)

    extend(seed, 1, start - 1 + len)
    |> String.slice(start - 1, len)
    |> IO.inspect()
  end

  def part2(_input) do
    :todo
  end
end
