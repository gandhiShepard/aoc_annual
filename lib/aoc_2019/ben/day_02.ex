defmodule Aoc2019.Ben.Day02 do
  @moduledoc """
  --- Day 2: 1202 Program Alarm ---
  """

  def intcode_terminal(input, opts \\ []) do
    run(input, opts)
  end

  def run(input, opts) when is_binary(input) do
    input
    |> make_map_with_index()
    |> apply_opts(opts)
    |> read()
    |> evaluate()
    |> loop?()
  end

  def run({data, next_range} = input) when is_tuple(input) do
    read(data, next_range)
    |> evaluate()
    |> loop?()
    # |> dbg()
  end

  defp apply_opts(index_map, []), do: index_map
  defp apply_opts(index_map, opts) do
    Enum.reduce(opts, index_map, fn {_, {pos, val}}, acc -> Map.put(acc, pos, val) end)
  end

  def read(index_map, range \\ 0..3//1)
  def read(index_map, range), do: {index_map, Enum.map(range, &Map.get(index_map, &1)), Enum.map(range, & &1 + 4)}

  def evaluate({data, [1, get_from_1, get_from_2, put_at], next_range}), 
    do:
      with(
        first_value = Map.get(data, get_from_1),
        second_value = Map.get(data, get_from_2),
        sum = first_value + second_value,
        updated_data = %{data | put_at => sum},
        do: {updated_data, next_range}
      )

  def evaluate({data, [2, get_from_1, get_from_2, put_at], next_range}), 
    do:
      with(
        first_value = Map.get(data, get_from_1),
        second_value = Map.get(data, get_from_2),
        product = first_value * second_value,

        updated_data = %{data | put_at => product},
        do: {updated_data, next_range}
      )

  def evaluate({data, [99, _get_from_1, _get_from_2, _put_at], _next_range}), 
    do: (for i <- 0..(map_size(data) - 1), do: Map.get(data, i)) |> Enum.join(",")

  def loop?(data) when is_binary(data), do: data
  def loop?({_data, _next_range} = data), do: run(data)


  # def intcode_terminal_pairs(input) do
  #
  # end


  defp make_map_with_index(input), 
    do:
    input
    |> String.split(",") 
    |> Enum.map(fn x -> String.trim(x) |> String.to_integer() end) 
		|> Enum.with_index(0) 
		|> Enum.into(%{}, fn {k, v} -> {v, k} end)



end
