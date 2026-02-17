defmodule Fibonacci.Test do
  use ExUnit.Case

  alias ProjectONE.Recursion.Fibonacci

  describe "fib/1" do
    test "fib n" do
      n = 10
      expected_result = 55

      assert expected_result == Fibonacci.fib(n)
    end

    test "fib 1" do
      n = 1
      expected_result = 1

      assert expected_result == Fibonacci.fib(n)
    end

    test "fib 0" do
      n = 0
      expected_result = 0

      assert expected_result == Fibonacci.fib(n)
    end
  end
end
