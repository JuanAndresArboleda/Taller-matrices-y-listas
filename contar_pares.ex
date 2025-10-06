defmodule ContarPares do
  def contar(list), do: contar(list, 0)

  defp contar([], acc), do: acc

  defp contar([h | t], acc) when is_integer(h) and rem(h, 2) == 0 do
    contar(t, acc + 1)
  end

  defp contar([_ | t], acc), do: contar(t, acc)
end
IO.puts ContarPares.contar([1, 2, 3, 4, 6, 7])
