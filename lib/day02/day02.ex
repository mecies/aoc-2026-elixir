defmodule Day02 do
  def part1(input) do
    order = %{"r" => 1, "o" => 2, "y" => 3, "g" => 4, "b" => 5, "v" => 6}

    chars = input |> String.trim() |> String.graphemes()

    {distance, _current} =
      Enum.reduce(chars, {0, 1}, fn char, {distance, current} ->
        target = order[char]

        step =
          if target > current do
            target - current
          else
            6 - (current - target)
          end

        {distance + step, target}
      end)

    IO.puts(distance)
    :todo
  end

  def part2(_input) do
    :todo
  end
end
