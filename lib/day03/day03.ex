defmodule Day03 do
  def part1(input) do
    grid =
      input
      |> String.split("\n", trim: true)
      |> Enum.map(&String.graphemes/1)

    rows = length(grid)
    cols = length(hd(grid))

    at = fn x, y -> grid |> Enum.at(y) |> Enum.at(x) end

    rectangles_count =
      for {row, y} <- Enum.with_index(grid),
          {char, x} <- Enum.with_index(row),
          char == "#",
          d <- 1..(rows - y - 1)//1,
          x + d < cols,
          at.(x + d, y) == "#",
          at.(x, y + d) == "#",
          at.(x + d, y + d) == "#" do
        {x, y, d}
      end
      |> length()

    IO.puts(rectangles_count)
  end

  def part2(_input) do
    :todo
  end
end
