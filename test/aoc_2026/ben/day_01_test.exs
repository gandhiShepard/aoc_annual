defmodule Ben.Day01Test do
  use ExUnit.Case, async: true

  alias Ben.Aoc2026.Day01
  doctest Day01, import: true

  describe "Part 1" do
    test "should return an integer indicating the  product of the three most common ids" do
      example_data = "test/aoc_2026/ben/data/day_01_example_data.txt"
      assert Day01.part1(example_data) == 186276

      data = "test/aoc_2026/ben/data/day_01_data.txt"
      assert Day01.part1(data) == 687028804
    end
  end

  describe "Part 2" do
    test "should return an integer indicating the  product of the three most common ids" do
      example_data = "test/aoc_2026/ben/data/day_01_example_data.txt"
      assert Day01.part2(example_data) == 193050

      data = "test/aoc_2026/ben/data/day_01_data.txt"
      assert Day01.part2(data) == 312967830
    end
  end
end
