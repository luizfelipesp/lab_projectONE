defmodule ProjectONE.Recursion.Matematica do
  require Logger

  def porcentagem(porcen) when is_number(porcen) do
    Logger.warning("#{porcen} porcento de ???? qual numero?")
  end

  def porcentagem(_qualquercoisa), do: Logger.error("Apenas numeros.")

  def porcentagem(porcen, numero) when is_number(porcen) and is_number(numero) do
    {:ok, "#{porcen} porcento de #{numero} é igual á #{porcen * numero / 100}!"}
  end
end
