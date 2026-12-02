defmodule Ben.Aoc2026.Day01 do
  @moduledoc ~S"""
  Day 01 - Dusty Shed
  """

  @doc ~S"""
  part1/1 takes a string of numbers(ids) separated by a carrage return and finds the 3 most common "ids" and multiplies these together.
  """

  @data_root "test/aoc_2026/ben/data/"

  @spec part1(String.t()) :: non_neg_integer
  def part1(@data_root <> _rest_of_path = path_to_data) do
    path_to_data
    |> stream_input()
    |> Stream.map(fn x -> String.to_integer(x) end)
    |> Enum.reduce(%{}, fn id, acc -> Map.update(acc, id, 1, fn x -> x + 1 end) end)
    |> Map.to_list()
    |> Enum.sort(fn {_, count1}, {_, count2} -> count1 > count2 end)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {id, _count}, acc -> acc * id end)
  end

  # ------------------------------------------------------------------------------

  @doc ~S"""
  part2/1 takes a string of numbers(ids) separated by a carrage return and finds the 3 LEAST common "ids" and multiplies these together.
  """

  @spec part2(String.t()) :: non_neg_integer
  def part2(@data_root <> _rest_of_path = path_to_data) do
    path_to_data
    |> stream_input()
    |> Stream.map(fn x -> String.to_integer(x) end)
    |> Enum.reduce(%{}, fn id, acc -> Map.update(acc, id, 1, fn x -> x + 1 end) end)
    |> Map.to_list()
    |> Enum.sort(fn {_, count1}, {_, count2} -> count1 > count2 end)
    |> Enum.take(-3)
    |> Enum.reduce(1, fn {id, _count}, acc -> acc * id end)
  end

  # ------------------------------------------------------------------------------

  defp stream_input(input) do
    File.stream!(input) |> Stream.map(&String.trim/1)
  end
end
