defmodule InvertirLista do
  def invertir(list), do: invertir(list, [])

  defp invertir([], acc), do: acc
  defp invertir([h | t], acc), do: invertir(t, [h | acc])
end

IO.inspect(InvertirLista.invertir([1, 2, 3, 4]), label: "Resultado")
