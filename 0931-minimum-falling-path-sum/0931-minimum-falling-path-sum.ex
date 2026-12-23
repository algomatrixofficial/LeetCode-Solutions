# Brute Force
#
# defmodule Solution do
#   @spec min_falling_path_sum(matrix :: [[integer]]) :: integer
#   def min_falling_path_sum(matrix) do
#     g = matrix |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     n = tuple_size(g)
#     0..(n - 1) |> Enum.map(&fall(g, n, 0, &1)) |> Enum.min()
#   end
#
#   def fall(_, n, _, j) when j < 0 or j >= n, do: :infinity
#
#   def fall(g, n, i, j) do
#     v = elem(elem(g, i), j)
#     if i == n - 1 do
#       v
#     else
#       v + Enum.min([fall(g, n, i + 1, j - 1), fall(g, n, i + 1, j), fall(g, n, i + 1, j + 1)])
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec min_falling_path_sum(matrix :: [[integer]]) :: integer
#   def min_falling_path_sum(matrix) do
#     g = matrix |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     n = tuple_size(g)
#     {vals, _} = Enum.map_reduce(0..(n - 1), %{}, fn j, memo -> fall(g, n, 0, j, memo) end)
#     Enum.min(vals)
#   end
#
#   def fall(_, n, _, j, memo) when j < 0 or j >= n, do: {:infinity, memo}
#
#   def fall(g, n, i, j, memo) do
#     v = elem(elem(g, i), j)
#     cond do
#       i == n - 1 -> {v, memo}
#       Map.has_key?(memo, {i, j}) -> {memo[{i, j}], memo}
#       true ->
#         {a, memo} = fall(g, n, i + 1, j - 1, memo)
#         {b, memo} = fall(g, n, i + 1, j, memo)
#         {c, memo} = fall(g, n, i + 1, j + 1, memo)
#         res = v + Enum.min([a, b, c])
#         {res, Map.put(memo, {i, j}, res)}
#     end
#   end
# end

defmodule Solution do
  @spec min_falling_path_sum(matrix :: [[integer]]) :: integer
  def min_falling_path_sum([first | rest]) do
    rest
    |> Enum.reduce(first, fn row, dp ->
      t = List.to_tuple(dp)
      n = tuple_size(t)
      row
      |> Enum.with_index()
      |> Enum.map(fn {v, j} ->
        best = elem(t, j)
        best = if j > 0, do: min(best, elem(t, j - 1)), else: best
        best = if j < n - 1, do: min(best, elem(t, j + 1)), else: best
        v + best
      end)
    end)
    |> Enum.min()
  end
end
