defmodule ProjectONE.Recursion do
  @moduledoc """
  This moudle is reponsible for call all recursion feat
  """

  alias ProjectONE.Recursion.Acumulador
  alias ProjectONE.Recursion.Fibonacci
  alias ProjectONE.Recursion.Potencia
  alias ProjectONE.Recursion.SequeciaNumerica
  alias ProjectONE.Recursion.Verificador


  defdelegate fib(n), to: Fibonacci, as: :fib
  defdelegate sum(list), to: Acumulador, as: :sum
  defdelegate lista(list), to: Potencia, as: :lista
  defdelegate p(n), to: SequeciaNumerica, as: :p
  defdelegate is_in_the_list?(list, n), to: Verificador, as: :is_in_the_list?
end
