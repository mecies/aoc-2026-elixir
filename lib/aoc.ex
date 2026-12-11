defmodule Aoc do
  @moduledoc "Helpers shared by every day."

  @doc """
  Reads a text file from a day's directory and returns it as one string.

      Aoc.read(1)             # lib/day01/input.txt
      Aoc.read(1, "example")  # lib/day01/example.txt
  """
  def read(day, name \\ "input") do
    File.read!(Path.join(["lib", dir(day), name <> ".txt"]))
  end

  @doc "The module holding a day's solution: 1 -> Day01"
  def module(day) do
    Module.concat([String.capitalize(dir(day))])
  end

  # 1 -> "day01"
  defp dir(day) do
    "day" <> String.pad_leading(Integer.to_string(day), 2, "0")
  end
end
