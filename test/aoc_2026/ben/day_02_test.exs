defmodule Ben.Day02Test do
  use ExUnit.Case, async: true

  alias Ben.Aoc2026.Day02

  @data "bbgorbobbobvbbrgrvrroovoovvgggooovbogboobvoogroorrvbgborgrorroogboobvoboroovrobbovgbovrborooroboorobgoorrbbvoobboogrrvbrgbvoboogbvbvrboroogovrgggrorgbooogboogrrovooovbbogvorbgobgrvggbogbvorvvgbbboborbbgovroogoogoorgoovgbgbvrorrorbovrogrgvrrooogoooggvoovovborgogroboorbbgggrooroorrorbgobrbrgbbogbrbogrrorgrvrroovvbbobgbogoorggborooooogbgvrbobbooovrgrbvrorgovbovbgbvggrogrrbgovvrgbovorvgbgovoooogrobggbrvgrrgrobgorbrvoogrogooboobrrgobbrbgoorvbrogvbgrbbbbgbobgbbgovbvogorbbboobvvvooobrogvgovvboggrrvborobrbrgrrrrgrrggobgbobbggroorogoobrbbrbobbbbggrgorooggrgroorobbrgvrorbbbbovbrgrbroogoobobbboggvobrrobrovgvrbvgroorgbgogovrorbvvbobbbobvggrrborgbrvovvvgvorbobgboobbbbgoorboggrobrbrggvgrbvbgbvvrggobvoororobgbvrgbgbbooooobbooborrogggorovgbbobgbbvrggovogobboobgrrrbbgborbbrvgrbbvvvbgbrvooooororobobvgrovogvrvogoogbvoobrgrovboobrbgovboboboobgbvvoorbogbggbbvrovrgggovrbovogggovbggboobbbgggrobobgobbvoorborbooogvbvvgbgrogrrrbobggvvgoorrvrooobroboroorobgbogrgorbgvbgogogvboooobrrrrogrggrvrbovobogbvoboogovbbrobobbggv"

  describe "Part 1" do
    test "should return an integer indicating the the amount of steps it took to follow the program to the last instruction" do
      # example_data = "test/aoc_2026/ben/data/day_02_example_data.txt"
      # example_data = "./test/aoc_2026/ben/data/day_02_example_data.txt" |> File.read!() |> String.trim()
      
      example_data = "obbvb"

      assert Day02.part1(example_data) == 16
      
      assert Day02.part1("roygbv") == 11
      assert Day02.part1("vbgyor") == 30
      assert Day02.part1("vvvvvv") == 35

      assert Day02.part1(@data) == 3665
    end
  end

  describe "Part 2" do
    test "should return an integer indicating the maximum steps possible after rearranging the program for maximum steps" do
      example_data = "rybryb"
      assert Day02.part2(example_data) == 32

      assert Day02.part2("vrvbvg") == 33
      assert Day02.part2("groovyyoyo") == 55
      assert Day02.part2("roygbvroygbvroygbv") == 103

      assert Day02.part2(@data) == 6031
    end
  end
end

