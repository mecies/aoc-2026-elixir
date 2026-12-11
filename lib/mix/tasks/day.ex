defmodule Mix.Tasks.Day do
  @shortdoc "Runs a day's solution: mix day 1 [example]"
  @moduledoc """
  Runs both parts of a day and prints the answers.

      mix day 1            # reads lib/day01/input.txt
      mix day 1 example    # reads lib/day01/example.txt
  """
  use Mix.Task

  @impl true
  def run([day]), do: run([day, "input"])

  def run([day, file]) do
    day = String.to_integer(day)
    input = Aoc.read(day, file)
    module = Aoc.module(day)

    IO.puts("Part 1: " <> inspect(module.part1(input)))
    IO.puts("Part 2: " <> inspect(module.part2(input)))
  end

  def run(_), do: Mix.raise("Usage: mix day <number> [example]")
end
