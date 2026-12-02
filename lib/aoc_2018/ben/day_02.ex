defmodule Aoc2018.Ben.Day02 do
  @moduledoc """
  --- Day 2: Inventory Management System ---
  """
  
  def checksum(input) do
    input
    |> String.split()
    |> Enum.map(&letter_frequency/1)
    |> Enum.reduce([], fn 
      map, acc -> 
        result = Enum.reduce(map, %{"doubles" => 0, "triples" => 0}, fn 
          {_k, 2}, acc -> Map.update(acc, "doubles", 1, & &1 + 1)
          {_k, 3}, acc -> Map.update(acc, "triples", 1, & &1 + 1) 
          {_k, _v}, acc -> acc 
        end)
        [result | acc]
    end)
    |> Enum.reduce({0, 0}, fn 
      %{"doubles" => 0, "triples" => 0}, acc -> acc 
      %{"doubles" => 0, "triples" => _}, {doubles, triples} -> {doubles, triples + 1} 
      %{"doubles" => _, "triples" => 0}, {doubles, triples} -> {doubles + 1, triples} 
      %{"doubles" => _, "triples" => _}, {doubles, triples} -> {doubles + 1, triples + 1} 
    end)
    |> then(fn {doubles, triples} -> doubles * triples end)
  end

  defp letter_frequency(str), do: do_freq(str, %{})
  defp do_freq("", acc), do: acc
  defp do_freq(<<c>> <> rest, acc), do: do_freq(rest, Map.update(acc, <<c>>, 1, & &1 + 1))

  def common_letters(input) do
    input
    |> String.split()
    |> search_list()
  end

  def search_list([a | rest]), do: do_search(rest, rest, a)

  defp do_search([], snapshot, _primary), do: search_list(snapshot)
  defp do_search([current | search_list], snapshot, primary) do
    case two_words_with_same_characters_in_same_position_but_one(primary, current) do
      "" -> do_search(search_list, snapshot, primary)
      common_letters_found -> common_letters_found
    end
  end

  def two_words_with_same_characters_in_same_position_but_one(a, b), do: do_diff(a, b, "", 0) 

  defp do_diff("", "", same, 1), do: same
  defp do_diff(_a, _b, _same, 2), do: ""
  defp do_diff(<<c>> <> a, <<c>> <> b, same, off_by) when off_by < 2, do: do_diff(a, b, same <> <<c>>, off_by)
  defp do_diff(<<_>> <> a, <<_>> <> b, same, off_by) when off_by < 2, do: do_diff(a, b, same, off_by + 1)

end
