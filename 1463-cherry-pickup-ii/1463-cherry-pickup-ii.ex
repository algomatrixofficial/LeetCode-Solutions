# Brute Force
#
# defmodule Solution do
#   @spec cherry_pickup(grid :: [[integer]]) :: integer
#   def cherry_pickup(grid) do
#     g = grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     n = tuple_size(elem(g, 0))
#     best(g, tuple_size(g), n, 0, 0, n - 1)
#   end
#
#   def best(_, _, n, _, c1, c2) when c1 < 0 or c1 >= n or c2 < 0 or c2 >= n, do: -1_000_000_000
#
#   def best(g, m, n, r, c1, c2) do
#     row = elem(g, r)
#     here = if c1 == c2, do: elem(row, c1), else: elem(row, c1) + elem(row, c2)
#
#     if r == m - 1 do
#       here
#     else
#       here + Enum.max(for d1 <- -1..1, d2 <- -1..1, do: best(g, m, n, r + 1, c1 + d1, c2 + d2))
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec cherry_pickup(grid :: [[integer]]) :: integer
#   def cherry_pickup(grid) do
#     g = grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     n = tuple_size(elem(g, 0))
#     {ans, _} = best(g, tuple_size(g), n, 0, 0, n - 1, %{})
#     ans
#   end
#
#   def best(_, _, n, _, c1, c2, memo) when c1 < 0 or c1 >= n or c2 < 0 or c2 >= n, do: {-1_000_000_000, memo}
#
#   def best(g, m, n, r, c1, c2, memo) do
#     case Map.fetch(memo, {r, c1, c2}) do
#       {:ok, v} ->
#         {v, memo}
#
#       :error ->
#         row = elem(g, r)
#         here = if c1 == c2, do: elem(row, c1), else: elem(row, c1) + elem(row, c2)
#
#         {res, memo} =
#           if r == m - 1 do
#             {here, memo}
#           else
#             moves = for d1 <- -1..1, d2 <- -1..1, do: {d1, d2}
#             {vals, memo} = Enum.map_reduce(moves, memo, fn {d1, d2}, mm -> best(g, m, n, r + 1, c1 + d1, c2 + d2, mm) end)
#             {here + Enum.max(vals), memo}
#           end
#
#         {res, Map.put(memo, {r, c1, c2}, res)}
#     end
#   end
# end

defmodule Solution do
  @spec cherry_pickup(grid :: [[integer]]) :: integer
  def cherry_pickup([first | rest]) do
    n = length(first)
    neg = -1_000_000_000
    top = List.to_tuple(first)
    start = %{{0, n - 1} => elem(top, 0) + if(n > 1, do: elem(top, n - 1), else: 0)}

    final =
      Enum.reduce(rest, start, fn row, dp ->
        t = List.to_tuple(row)

        for c1 <- 0..(n - 1), c2 <- 0..(n - 1), reduce: %{} do
          acc ->
            prev =
              for p1 <- (c1 - 1)..(c1 + 1), p2 <- (c2 - 1)..(c2 + 1), reduce: neg do
                b -> max(b, Map.get(dp, {p1, p2}, neg))
              end

            if prev == neg do
              acc
            else
              gain = if c1 == c2, do: elem(t, c1), else: elem(t, c1) + elem(t, c2)
              Map.put(acc, {c1, c2}, prev + gain)
            end
        end
      end)

    final |> Map.values() |> Enum.max()
  end
end
