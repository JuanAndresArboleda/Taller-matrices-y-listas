defmodule TransponerMatriz do
  def transponer([]), do: []
  def transponer([[] | _]), do: []

  def transponer(matriz) do
    [primera_columna(matriz) | transponer(resto_columnas(matriz))]
  end

  defp primera_columna(matriz) do
    matriz
    |> Enum.filter(&(&1 != []))
    |> Enum.map(&hd/1)
  end

  defp resto_columnas(matriz) do
    matriz
    |> Enum.map(fn
      [] -> []
      [_ | t] -> t
    end)
    |> Enum.filter(&(&1 != []))
  end
end

IO.inspect(TransponerMatriz.transponer([[1, 2, 3], [4, 5, 6]]), label: "Transpuesta")
