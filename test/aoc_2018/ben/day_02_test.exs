defmodule Aoc2018.Ben.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc2018.Ben.Day02

  describe "checksum/1" do
    test "should return an integer indicating the checksum" do
      data = """
      abcdef
      bababc
      abbcde
      abcccd
      aabcdd
      abcdee
      ababab
      """  

      challenge_data = "./test/aoc_2018/ben/data/day_02" |> File.read!()

      assert Day02.checksum(data) == 12
      assert Day02.checksum(challenge_data) == 7134
    end
  end

  describe "common_letters/1" do
    test "should return an integer indicating the checksum" do
      data = """
      abcde
      fghij
      klmno
      pqrst
      fguij
      axcye
      wvxyz
      """  

      puzzle_input = "./test/aoc_2018/ben/data/day_02" |> File.read!()

      assert Day02.common_letters(data) == "fgij"
      assert Day02.common_letters(puzzle_input) == "kbqwtcvzhmhpoelrnaxydifyb"
    end
  end

  test "two_words_with_same_characters_in_same_position_but_one/2" do
    assert Day02.two_words_with_same_characters_in_same_position_but_one("fghij", "fguij") == "fgij"
    assert Day02.two_words_with_same_characters_in_same_position_but_one("abcde", "axcye") == ""
  end

end
