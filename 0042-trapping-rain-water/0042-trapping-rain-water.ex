# Brute Force
#
# defmodule Solution do
#   @spec trap(height :: [integer]) :: integer
#   def trap(height) do
#     n = length(height)
#     Enum.reduce(0..(n - 1), 0, fn i, total ->
#       left_max = height |> Enum.take(i + 1) |> Enum.max()
#       right_max = height |> Enum.drop(i) |> Enum.max()
#       total + min(left_max, right_max) - Enum.at(height, i)
#     end)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec trap(height :: [integer]) :: integer
#   def trap(height) do
#     prefix_max = height |> Enum.scan(&max/2)
#     suffix_max = height |> Enum.reverse() |> Enum.scan(&max/2) |> Enum.reverse()
#     Enum.zip([prefix_max, suffix_max, height])
#     |> Enum.reduce(0, fn {p, s, h}, total -> total + min(p, s) - h end)
#   end
# end

defmodule Solution do
  @spec trap(height :: [integer]) :: integer
  def trap(height) do
    t = List.to_tuple(height)
    walk(t, 0, tuple_size(t) - 1, 0, 0, 0)
  end

  defp walk(_t, left, right, _lm, _rm, total) when left >= right, do: total
  defp walk(t, left, right, lm, rm, total) do
    hl = elem(t, left)
    hr = elem(t, right)
    cond do
      hl <= hr and lm > hl -> walk(t, left + 1, right, lm, rm, total + lm - hl)
      hl <= hr -> walk(t, left + 1, right, hl, rm, total)
      rm > hr -> walk(t, left, right - 1, lm, rm, total + rm - hr)
      true -> walk(t, left, right - 1, lm, hr, total)
    end
  end
end
