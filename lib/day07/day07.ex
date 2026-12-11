defmodule Day07 do
  defp parse_step(line), do: line |> String.split(" ") |> to_step()

  defp to_step([name, "is", "at", xy]), do: {name, {:at, parse_xy(xy)}}
  defp to_step([name, "is", "between", a, "and", b]), do: {name, {:between, a, b}}
  defp to_step([name, "is", dxy, "from", other]), do: {name, {:from, parse_xy(dxy), other}}

  defp parse_xy(s),
    do: s |> String.split(",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()

  defp locate(name, steps) do
    case steps[name] do
      {:at, xy} ->
        xy

      {:from, {dx, dy}, other} ->
        {x, y} = locate(other, steps)
        {x + dx, y + dy}

      {:between, a, b} ->
        {lax, lay} = locate(a, steps)
        {lbx, lby} = locate(b, steps)

        {div(lax + lbx, 2), div(lay + lby, 2)}
    end
  end

  def part1(input) do
    steps =
      input
      |> String.split("\n", trim: true)
      |> Enum.map(&parse_step/1)
      |> Map.new()

    locate("GIANTX", steps)
  end

  def part2(_input) do
    :todo
  end
end
