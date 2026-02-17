defmodule ProjectONE.Recursion.AcumuladorTest do
  use ExUnit.Case
  alias ProjectONE.Recursion.Acumulador

  describe "sum/1" do
    test "dado uma lista e um acumulador, retorna o total do acumulador" do
      list = [1, 2, 3, 4]
      expected_result = 10

      assert expected_result == Acumulador.sum(list)
    end

    test "give 0 must be 0 return" do
      list = []
      expected_result = 0

      assert expected_result == Acumulador.sum(list)
    end
  end
end
