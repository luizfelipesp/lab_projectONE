defmodule ProjectONE.CodeWars.WeirdWayToSumTest do
  use ExUnit.Case

  alias ProjectONE.CodeWars.WeirdWayToSum

  describe "add/2" do
    test "small test" do
      input = [{2, 11, 13}, {0, 1, 1}, {0, 0, 0}, {16, 18, 214}, {26, 39, 515}, {122, 81, 1103}]

      Enum.each(input, fn {int_a, int_b, expected_result} ->
        assert WeirdWayToSum.add(int_a, int_b) == expected_result
      end)
    end
  end
end
