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

  # def add(int_a, int_b) when int_a > int_b do
  #   build_calculate("#{int_a}", "#{int_b}")
  # end

  def add(int_a, int_b) do
    int_a_reversed = Integer.digits(int_a) |> Enum.reverse()
    int_b_reversed = Integer.digits(int_b) |> Enum.reverse()

    do_add(int_a_reversed, int_b_reversed, [])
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

  # def add(int_a, int_b) do

  #   build_calculate("#{int_a}", "#{int_b}")
  # end

  # defp build_calculate(std_number_a, std_number_b) do
  #   lt_number_a =
  #     String.codepoints(std_number_a)
  #     |> Enum.map(fn x -> String.to_integer(x) end)

  #   lt_number_b =
  #     String.codepoints(std_number_b)
  #     |> Enum.map(fn x -> String.to_integer(x) end)

  #   calculate(lt_number_a, lt_number_b)
  # end

  # defp calculate(lt_number_a, lt_number_b, result \\ "")

  # defp calculate([], [], result), do: String.to_integer(result)

  # defp calculate([h | t], [x | y], result) do
  #   f_calculate = h + x

  #   calculate(t, y, "#{f_calculate}" <> result)
  # end
end

# defp parse(int_a, int_)

# def calculate({[x, y], [h | t]}) do
#   Enum.map(list_a, fn n ->
#     String.to_integer(n) + String.to_integer(h)
#   end)
# end

# def separe(a, b, tuple) do
#   Enum.map(a, fn x -> String.to_integer(x) end)

#   int_list_a =
#     String.codepoints("#{b}")
#     |> Enum.map(fn x ->
#       Tuple
#       String.to_integer()
#     end)

#   int_list_b =
#     String.codepoints("#{a}")
#     |> Enum.map(fn x -> String.to_integer() end)

#   {int_list_a, int_list_b}
# end

# defp do_add(a, b) do
#   Enum.into({a, b}, [],
#     fn x, _ ->
#       String.codepoints("#{elem(x, 0)}, #{elem(x, 1)}")
#     end)

# {["1", "6"], ["1", "6"]}
# end

# defp add_to_result([h | t], result) do

# end
#     defp convert_to_string(a, b) do

#     end

# Entranda: 16 e 18
#
# Ação: eu preciso fazer o 6 + 8 primeiro
# depois o 1 + 1, e devolver em INTEGER.
#
# Retornar: vamos usar uma variavel result. que será alimentada pelas acões
