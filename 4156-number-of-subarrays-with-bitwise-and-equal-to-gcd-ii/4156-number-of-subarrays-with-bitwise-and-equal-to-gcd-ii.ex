# Brute Force
#
# defmodule Solution do
#   import Bitwise
#
#   @spec count_subarrays(nums :: [integer], queries :: [[integer]]) :: [integer]
#   def count_subarrays(nums, queries) do
#     t = List.to_tuple(nums)
#     Enum.map(queries, fn [l, r] ->
#       Enum.reduce(l..r, 0, fn i, acc ->
#         {_, _, c} =
#           Enum.reduce(i..r, {elem(t, i), elem(t, i), 0}, fn j, {a, g, c} ->
#             a = a &&& elem(t, j)
#             g = Integer.gcd(g, elem(t, j))
#             {a, g, if(a == g, do: c + 1, else: c)}
#           end)
#         acc + c
#       end)
#     end)
#   end
# end

defmodule Solution do
  import Bitwise

  @spec count_subarrays(nums :: [integer], queries :: [[integer]]) :: [integer]
  def count_subarrays(nums, queries) do
    n = length(nums)
    b1 = :atomics.new(n + 2, signed: true)
    b2 = :atomics.new(n + 2, signed: true)
    by_right =
      queries
      |> Enum.with_index()
      |> Enum.group_by(fn {[_, r], _} -> r end, fn {[l, _], k} -> {l, k} end)
    {_, _, found} =
      Enum.reduce(nums, {[], 0, %{}}, fn x, {groups, j, found} ->
        updated = Enum.map(groups, fn {a, g, lo, hi} -> {a &&& x, Integer.gcd(g, x), lo, hi} end)
        merged = merge([{x, x, j, j} | updated])
        Enum.each(merged, fn {a, g, lo, hi} ->
          if a == g do
            add(b1, n, lo, 1)
            add(b1, n, hi + 1, -1)
            add(b2, n, lo, lo)
            add(b2, n, hi + 1, -(hi + 1))
          end
        end)
        found =
          Enum.reduce(Map.get(by_right, j, []), found, fn {l, k}, acc ->
            Map.put(acc, k, prefix_sum(b1, b2, j) - prefix_sum(b1, b2, l - 1))
          end)
        {merged, j + 1, found}
      end)
    Enum.map(0..(length(queries) - 1), &Map.fetch!(found, &1))
  end

  defp merge([{a, g, _lo1, hi1}, {a, g, lo2, _hi2} | rest]), do: merge([{a, g, lo2, hi1} | rest])
  defp merge([first | rest]), do: [first | merge(rest)]
  defp merge([]), do: []

  defp add(b, n, i, v) when i + 1 <= n + 1, do: add_loop(b, n, i + 1, v)
  defp add(_b, _n, _i, _v), do: :ok

  defp add_loop(b, n, i, v) when i <= n + 1 do
    :atomics.add(b, i, v)
    add_loop(b, n, i + (i &&& -i), v)
  end
  defp add_loop(_b, _n, _i, _v), do: :ok

  defp pre(_b, 0, s), do: s
  defp pre(b, i, s), do: pre(b, i - (i &&& -i), s + :atomics.get(b, i))

  defp prefix_sum(_b1, _b2, i) when i < 0, do: 0
  defp prefix_sum(b1, b2, i), do: pre(b1, i + 1, 0) * (i + 1) - pre(b2, i + 1, 0)
end
