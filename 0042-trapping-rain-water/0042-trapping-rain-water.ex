# Brute Force
#
# defmodule Solution do
#   @spec trap(height :: [integer]) :: integer
#   def trap(height) do
#     n = length(height)
#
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
#     prefix_max = Enum.scan(height, &max/2)
#     suffix_max = height |> Enum.reverse() |> Enum.scan(&max/2) |> Enum.reverse()
#
#     [height, prefix_max, suffix_max]
#     |> Enum.zip()
#     |> Enum.reduce(0, fn {h, p, s}, total -> total + min(p, s) - h end)
#   end
# end

defmodule Solution do
  @spec trap(height :: [integer]) :: integer
  def trap(height) do
    h = List.to_tuple(height)
    walk(h, 0, tuple_size(h) - 1, 0, 0, 0)
  end

  defp walk(_h, left, right, _left_max, _right_max, total) when left >= right, do: total

  defp walk(h, left, right, left_max, right_max, total) do
    hl = elem(h, left)
    hr = elem(h, right)

    if hl <= hr do
      if left_max > hl,
        do: walk(h, left + 1, right, left_max, right_max, total + left_max - hl),
        else: walk(h, left + 1, right, hl, right_max, total)
    else
      if right_max > hr,
        do: walk(h, left, right - 1, left_max, right_max, total + right_max - hr),
        else: walk(h, left, right - 1, left_max, hr, total)
    end
  end
end