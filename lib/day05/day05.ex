defmodule Day05 do
  defp press(value, 0, _buttons), do: [value]

  defp press(value, presses_left, buttons) do
    [
      value
      | Enum.flat_map(buttons, fn button ->
          press(apply_button(value, button), presses_left - 1, buttons)
        end)
    ]
  end

  defp apply_button(value, "bksp"), do: div(value, 10)
  defp apply_button(value, "oct"), do: value |> Integer.to_string(8) |> String.to_integer()
  defp apply_button(value, "*" <> a), do: value * String.to_integer(a)
  defp apply_button(value, "/" <> a), do: div(value, String.to_integer(a))

  defp apply_button(value, button) do
    if String.contains?(button, "->") do
      [a, b] = String.split(button, "->")
      value |> Integer.to_string() |> String.replace(a, b) |> String.to_integer()
    else
      if value == 0,
        do: String.to_integer(button),
        else: String.to_integer(Integer.to_string(value) <> button)
    end
  end

  def part1(input) do
    buttons =
      Regex.scan(~r/\[(.*?)\]/, input, capture: :all_but_first)
      |> List.flatten()

    Enum.map(buttons, fn button ->
      press(apply_button(0, button), 2, buttons)
    end)
    |> List.flatten()
    |> Enum.uniq()
    |> Enum.sum()
  end

  def part2(_input) do
    :todo
  end
end
