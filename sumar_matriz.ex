defmodule SumarMatriz do
  def sumar(matriz), do: sumar_matriz(matriz, 0)

  defp sumar_matriz([], acc), do: acc

  defp sumar_matriz([fila | resto], acc) when is_list(fila) do
    sumar_matriz(resto, acc + sumar_fila(fila))
  end

  defp sumar_fila(lista, acc \\ 0)

  defp sumar_fila([], acc), do: acc
  defp sumar_fila([h | t], acc) when is_number(h), do: sumar_fila(t, acc + h)
  defp sumar_fila([_ | t], acc), do: sumar_fila(t, acc)
end

IO.puts(SumarMatriz.sumar([[1, 2], [3, 4]]))
