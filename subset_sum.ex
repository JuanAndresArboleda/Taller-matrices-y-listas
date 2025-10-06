defmodule SubsetSum do

  def existe?(list, target), do: buscar_existencia(list, target, 0)

  defp buscar_existencia([], target, acc), do: acc == target
  defp buscar_existencia([h | t], target, acc) do
    buscar_existencia(t, target, acc) or buscar_existencia(t, target, acc + h)
  end

  def combinacion(list, target), do: buscar_combinacion(list, target, [])

  defp buscar_combinacion([], target, acc) do
    if Enum.sum(acc) == target, do: Enum.reverse(acc), else: nil
  end

  defp buscar_combinacion([h | t], target, acc) do
    case buscar_combinacion(t, target, [h | acc]) do
      nil -> buscar_combinacion(t, target, acc)
      combo -> combo
    end
  end
end

IO.inspect(SubsetSum.existe?([3, 34, 4, 12, 5, 2], 9), label: "Existe combinación")
