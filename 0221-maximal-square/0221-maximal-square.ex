# Brute Force
#
# defmodule Solution do
#   @spec maximal_square(matrix :: [[char]]) :: integer
#   def maximal_square(matrix) do
#     g = matrix |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     m = tuple_size(g)
#     n = tuple_size(elem(g, 0))
#
#     best =
#       for i <- 0..(m - 1), j <- 0..(n - 1), reduce: 0 do
#         acc -> max(acc, grow(g, m, n, i, j, 0))
#       end
#
#     best * best
#   end
#
#   def grow(g, m, n, i, j, k) do
#     if i + k < m and j + k < n and all_ones(g, i, j, k), do: grow(g, m, n, i, j, k + 1), else: k
#   end
#
#   def all_ones(g, i, j, k) do
#     Enum.all?(0..k, fn t -> one?(g, i + k, j + t) and one?(g, i + t, j + k) end)
#   end
#
#   def one?(g, i, j), do: elem(elem(g, i), j) in [?1, "1"]
# end

# Better Approach
#
# defmodule Solution do
#   @spec maximal_square(matrix :: [[char]]) :: integer
#   def maximal_square(matrix) do
#     {_, best} =
#       matrix
#       |> Enum.with_index(1)
#       |> Enum.reduce({%{}, 0}, fn {row, i}, acc ->
#         row
#         |> Enum.with_index(1)
#         |> Enum.reduce(acc, fn {c, j}, {dp, best} ->
#           if c in [?1, "1"] do
#             v = 1 + Enum.min([Map.get(dp, {i - 1, j}, 0), Map.get(dp, {i, j - 1}, 0), Map.get(dp, {i - 1, j - 1}, 0)])
#             {Map.put(dp, {i, j}, v), max(best, v)}
#           else
#             {dp, best}
#           end
#         end)
#       end)
#
#     best * best
#   end
# end

defmodule Solution do
  @spec maximal_square(matrix :: [[char]]) :: integer
  def maximal_square(matrix) do
    n = length(hd(matrix))

    {_, best} =
      Enum.reduce(matrix, {List.duplicate(0, n), 0}, fn row, {prev, best} ->
        {cur, {_, _, best}} =
          Enum.zip(row, prev)
          |> Enum.map_reduce({0, 0, best}, fn {c, up}, {left, diag, best} ->
            v = if c in [?1, "1"], do: 1 + Enum.min([up, left, diag]), else: 0
            {v, {v, up, max(best, v)}}
          end)

        {cur, best}
      end)

    best * best
  end
end
