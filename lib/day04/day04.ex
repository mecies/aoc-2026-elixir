# order
# r o y g b v

defmodule Day04 do
  def fits?(line, k) do
    columns =
      line
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.group_by(fn {_char, i} -> rem(i, k) end, fn {char, _i} -> char end)

    columns
    |> Map.values()
    |> Enum.all?(fn column ->
      column
      |> Enum.reject(fn char -> char == "?" end)
      |> Enum.uniq()
      |> length() <= 1
    end)
  end

  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn barcode ->
      Enum.find(1..String.length(barcode), fn k -> fits?(barcode, k) end)
    end)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> String.replace("\n", "")
    |> then(fn barcode ->
      Enum.find(1..String.length(barcode), fn k -> fits?(barcode, k) end)
    end)
  end
end
