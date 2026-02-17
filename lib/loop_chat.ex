defmodule ProjectONE.LoopChat do
  @moduledoc """
  Just make a loop chat with flags
  """

  def hello_what do
    IO.gets("Hello what? \n> ")
    |> String.trim()
    |> handler(:init)
  end

  defp handler(_, :exit), do: :ok

  defp handler(_, :continue), do: hello_what()

  defp handler("World", :init) do
    IO.puts("""

    Hello, World!!!

    """)

    handler("World", :exit)
  end

  defp handler(answer, :init) do
    IO.puts("""

    Wrong answer, try again

    #{answer}
    """)

    handler(answer, :continue)
  end
end
