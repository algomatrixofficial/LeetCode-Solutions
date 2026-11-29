# Brute Force
#
# defmodule Solution do
#   @spec is_match(s :: String.t, p :: String.t) :: boolean
#   def is_match(s, p), do: go(String.to_charlist(s), String.to_charlist(p))
#
#   def go(s, []), do: s == []
#   def go(s, [c, ?* | rest] = p) do
#     go(s, rest) or (s != [] and (hd(s) == c or c == ?.) and go(tl(s), p))
#   end
#   def go([], _), do: false
#   def go([a | s], [c | p]), do: (a == c or c == ?.) and go(s, p)
# end

# Better Approach
#
# defmodule Solution do
#   @spec is_match(s :: String.t, p :: String.t) :: boolean
#   def is_match(s, p) do
#     s = s |> String.to_charlist() |> List.to_tuple()
#     p = p |> String.to_charlist() |> List.to_tuple()
#     {ans, _} = go(s, p, 0, 0, %{})
#     ans
#   end
#
#   def go(s, p, i, j, memo) do
#     case Map.fetch(memo, {i, j}) do
#       {:ok, v} -> {v, memo}
#       :error ->
#         m = tuple_size(s)
#         n = tuple_size(p)
#         {ans, memo} =
#           if j == n do
#             {i == m, memo}
#           else
#             first = i < m and (elem(p, j) == elem(s, i) or elem(p, j) == ?.)
#             if j + 1 < n and elem(p, j + 1) == ?* do
#               {a, memo} = go(s, p, i, j + 2, memo)
#               if a, do: {true, memo}, else: (if first, do: go(s, p, i + 1, j, memo), else: {false, memo})
#             else
#               if first, do: go(s, p, i + 1, j + 1, memo), else: {false, memo}
#             end
#           end
#         {ans, Map.put(memo, {i, j}, ans)}
#     end
#   end
# end

defmodule Solution do
  @spec is_match(s :: String.t, p :: String.t) :: boolean
  def is_match(s, p) do
    s = s |> String.to_charlist() |> List.to_tuple()
    p = p |> String.to_charlist() |> List.to_tuple()
    m = tuple_size(s)
    n = tuple_size(p)
    dp =
      Enum.reduce(m..0//-1, %{}, fn i, dp ->
        Enum.reduce((n - 1)..0//-1, dp, fn j, dp ->
          first = i < m and (elem(p, j) == elem(s, i) or elem(p, j) == ?.)
          v =
            if j + 1 < n and elem(p, j + 1) == ?* do
              get(dp, i, j + 2, m, n) or (first and get(dp, i + 1, j, m, n))
            else
              first and get(dp, i + 1, j + 1, m, n)
            end
          Map.put(dp, {i, j}, v)
        end)
      end)
    get(dp, 0, 0, m, n)
  end

  def get(_dp, i, j, m, n) when j >= n, do: i == m and j == n
  def get(_dp, i, _j, m, _n) when i > m, do: false
  def get(dp, i, j, _m, _n), do: Map.get(dp, {i, j}, false)
end
