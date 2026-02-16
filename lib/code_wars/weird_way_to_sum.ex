defmodule ProjectONE.CodeWars.WeirdWayToSum do
  @moduledoc """
  A Taka exercise praticie, kyu 7.
  better see how it will work

  Math, 15 + 16 = 31
  Exercise, 15 + 16 = 211

  because, we need plus 1 + 1 and 5 + 6.

    15
  + 16
  _____
  2 1 1
  """

  def add(int_a, int_b) do
    list_a_reversed = Integer.digits(int_a) |> Enum.reverse()
    list_b_reversed = Integer.digits(int_b) |> Enum.reverse()

    do_add(list_a_reversed, list_b_reversed, [])
  end

  defp do_add([], [], result), do: build_result(result)

  defp do_add([], [h | t], result), do: do_add([], t, [h | result])

  defp do_add([h | t], [], result), do: do_add([], t, [h | result])

  defp do_add([h_a | t_a], [h_b | t_b], result) do
    do_add(t_a, t_b, [h_a + h_b | result])
  end

  defp build_result(result, string \\ "") do
    result
    |> Enum.map(fn x -> "#{x}" <> string end)
    |> List.to_string()
    |> String.to_integer()
  end
end
