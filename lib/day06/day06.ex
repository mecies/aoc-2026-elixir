defmodule Day06 do
  defp peel(map) when map_size(map) == 1, do: map |> Map.keys() |> hd()

  defp peel(map) do
    edges =
      map
      |> Enum.filter(fn {_light, neighbours} -> MapSet.size(neighbours) < 4 end)
      |> Enum.map(fn {light, _} -> light end)
      |> MapSet.new()

    map =
      map
      |> Map.drop(MapSet.to_list(edges))
      |> Map.new(fn {light, neighbours} -> {light, MapSet.difference(neighbours, edges)} end)

    peel(map)
  end

  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      [left, right] = String.split(line, "-")
      {left, String.split(right, ",")}
    end)
    |> Enum.reduce(%{}, fn {left, rights}, acc ->
      Enum.reduce(rights, acc, fn right, acc ->
        acc
        |> Map.update(left, MapSet.new([right]), &MapSet.put(&1, right))
        |> Map.update(right, MapSet.new([left]), &MapSet.put(&1, left))
      end)
    end)
    |> peel()
    |> IO.inspect()
  end

  def part2(_input) do
    :todo
  end
end
