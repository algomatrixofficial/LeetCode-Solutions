# Brute Force
#
# defmodule Solution do
#   @spec is_match(s :: String.t, p :: String.t) :: boolean
#   def is_match(s, p), do: go(String.to_charlist(s), String.to_charlist(p))
#
#   defp go([], []), do: true
#   defp go(s, [?* | pt]), do: go(s, pt) or (s != [] and go(tl(s), [?* | pt]))
#   defp go([_ | st], [?? | pt]), do: go(st, pt)
#   defp go([c | st], [c | pt]), do: go(st, pt)
#   defp go(_, _), do: false
# end

# Better Approach
#
# defmodule Solution do
#   @spec is_match(s :: String.t, p :: String.t) :: boolean
#   def is_match(s, p) do
#     st = s |> String.to_charlist() |> List.to_tuple()
#     pt = p |> String.to_charlist() |> List.to_tuple()
#     {res, _} = go(0, 0, st, pt, %{})
#     res
#   end
#
#   defp go(i, j, st, pt, memo) do
#     case memo do
#       %{{^i, ^j} => v} -> {v, memo}
#       _ ->
#         {v, memo} =
#           cond do
#             j == tuple_size(pt) -> {i == tuple_size(st), memo}
#             elem(pt, j) == ?* ->
#               {a, memo} = go(i, j + 1, st, pt, memo)
#               if a or i == tuple_size(st), do: {a, memo}, else: go(i + 1, j, st, pt, memo)
#             i < tuple_size(st) and (elem(pt, j) == ?? or elem(pt, j) == elem(st, i)) ->
#               go(i + 1, j + 1, st, pt, memo)
#             true -> {false, memo}
#           end
#         {v, Map.put(memo, {i, j}, v)}
#     end
#   end
# end

defmodule Solution do
  @spec is_match(s :: String.t, p :: String.t) :: boolean
  def is_match(s, p) do
    st = s |> String.to_charlist() |> List.to_tuple()
    pt = p |> String.to_charlist() |> List.to_tuple()
    run(0, 0, -1, 0, st, pt)
  end

  defp run(i, j, star, mark, st, pt) do
    n = tuple_size(st)
    m = tuple_size(pt)
    cond do
      i < n and j < m and (elem(pt, j) == ?? or elem(pt, j) == elem(st, i)) -> run(i + 1, j + 1, star, mark, st, pt)
      j < m and elem(pt, j) == ?* -> run(i, j + 1, j, i, st, pt)
      i < n and star != -1 -> run(mark + 1, star + 1, star, mark + 1, st, pt)
      i < n -> false
      true -> Enum.all?(j..(m - 1)//1, &(elem(pt, &1) == ?*))
    end
  end
end
