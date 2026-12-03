defmodule Ben.Aoc2026.Day02 do
  @moduledoc ~S"""
  Day 02 - Fulminating Farmland

  Today's challenge asks us to count the steps it takes to follow a program. Then it asks us to reorder the program to maximize the steps the program needs to take.
  """

  @spec part1(String.t()) :: non_neg_integer
  def part1(program) do
    Stream.cycle(~w[r o y g b v])
    |> Enum.reduce_while({program, 0}, &reducer(&1, &2)) 
  end

  defp reducer(_, {"", count}), do: {:halt, count - 1}
  defp reducer("r", {program, 0}) when binary_part(program, 0, 1) == "r", do: {:cont, {program, 1}}
  defp reducer(<<letter>>, {<<letter>> <> rest, count}), do: {:cont, {rest, count + 1}}
  defp reducer(_, {program, count}), do: {:cont, {program, count + 1}}
  
  # ------------------------------------------------------------------------------

  @spec part2(String.t()) :: non_neg_integer
  def part2(program) do
    program
    |> String.split("", trim: true)
    |> Enum.sort_by(&priority/1)
    |> Enum.join()
    |> part1()
  end

  defp priority("r"), do: 1
  defp priority("v"), do: 2
  defp priority("b"), do: 3
  defp priority("g"), do: 4
  defp priority("y"), do: 5
  defp priority("o"), do: 6

end

