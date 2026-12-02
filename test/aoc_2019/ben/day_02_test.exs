defmodule Aoc2019.Ben.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc2019.Ben.Day02

  describe "opcode_terminal/1" do
    test "should return an integer" do
      data = "1,9,10,3,2,3,11,0,99,30,40,50"
      puzzle_data = "./test/aoc_2019/ben/data/day_02" |> File.read!()

      assert Day02.intcode_terminal("1,0,0,0,99") == "2,0,0,0,99"
      assert Day02.intcode_terminal("2,3,0,3,99") == "2,3,0,6,99"
      assert Day02.intcode_terminal("2,4,4,5,99,0") == "2,4,4,5,99,9801"
      assert Day02.intcode_terminal("1,1,1,4,99,5,6,0,99") == "30,1,1,4,2,5,6,0,99"
      assert Day02.intcode_terminal(data) == "3500,9,10,70,2,3,11,0,99,30,40,50"

      assert Day02.intcode_terminal(puzzle_data,
               change_postion_with: {1, 12},
               change_postion_wthi: {2, 2}
             )
             |> String.split(",")
             |> hd() == "2894520"
    end
  end

  # describe "opcode_terminal_2" do
  #   test "weird challenge" do
  #     puzzle_data = "./test/aoc_2019/ben/data/day_02" |> File.read!()
  #
  #     assert Day02.opcode_terminal_2(puzzle_data) == 1
  #   end 
  # end
end
