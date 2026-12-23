# Brute Force
#
# defmodule Solution do
#   @spec min_path_sum(grid :: [[integer]]) :: integer
#   def min_path_sum(grid) do
#     g = grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     best(g, tuple_size(g), tuple_size(elem(g, 0)), 0, 0)
#   end
#
#   def best(g, m, n, i, j) do
#     v = elem(elem(g, i), j)
#     cond do
#       i == m - 1 and j == n - 1 -> v
#       i == m - 1 -> v + best(g, m, n, i, j + 1)
#       j == n - 1 -> v + best(g, m, n, i + 1, j)
#       true -> v + min(best(g, m, n, i + 1, j), best(g, m, n, i, j + 1))
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec min_path_sum(grid :: [[integer]]) :: integer
#   def min_path_sum(grid) do
#     g = grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     {ans, _} = best(g, tuple_size(g), tuple_size(elem(g, 0)), 0, 0, %{})
#     ans
#   end
#
#   def best(g, m, n, i, j, memo) do
#     v = elem(elem(g, i), j)
#     cond do
#       i == m - 1 and j == n - 1 -> {v, memo}
#       Map.has_key?(memo, {i, j}) -> {memo[{i, j}], memo}
#       i == m - 1 ->
#         {r, memo} = best(g, m, n, i, j + 1, memo)
#         {v + r, Map.put(memo, {i, j}, v + r)}
#       j == n - 1 ->
#         {d, memo} = best(g, m, n, i + 1, j, memo)
#         {v + d, Map.put(memo, {i, j}, v + d)}
#       true ->
#         {d, memo} = best(g, m, n, i + 1, j, memo)
#         {r, memo} = best(g, m, n, i, j + 1, memo)
#         res = v + min(d, r)
#         {res, Map.put(memo, {i, j}, res)}
#     end
#   end
# end

defmodule Solution do
  @spec min_path_sum(grid :: [[integer]]) :: integer
  def min_path_sum(grid) do
    n = length(hd(grid))
    inf = 1_000_000_000
    start = [0 | List.duplicate(inf, n - 1)]

    grid
    |> Enum.reduce(start, fn row, dp ->
      {new_dp, _} =
        Enum.zip(row, dp)
        |> Enum.map_reduce(inf, fn {cell, up}, left ->
          v = cell + min(up, left)
          {v, v}
        end)

      new_dp
    end)
    |> List.last()
  end
end
