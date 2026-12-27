# Brute Force
#
# defmodule Solution do
#   import Bitwise
#
#   @spec count_subarrays(nums :: [integer]) :: integer
#   def count_subarrays(nums), do: run(nums, 0)
#
#   defp run([], acc), do: acc
#   defp run([h | t] = l, acc) do
#     {_, _, c} =
#       Enum.reduce(l, {h, h, 0}, fn x, {a, g, c} ->
#         a = a &&& x
#         g = Integer.gcd(g, x)
#         {a, g, if(a == g, do: c + 1, else: c)}
#       end)
#     run(t, acc + c)
#   end
# end

defmodule Solution do
  import Bitwise

  @spec count_subarrays(nums :: [integer]) :: integer
  def count_subarrays(nums) do
    {_, _, count} =
      Enum.reduce(nums, {[], 0, 0}, fn x, {groups, j, count} ->
        updated = Enum.map(groups, fn {a, g, lo, hi} -> {a &&& x, Integer.gcd(g, x), lo, hi} end)
        merged = merge([{x, x, j, j} | updated])
        good = Enum.reduce(merged, 0, fn {a, g, lo, hi}, s -> if a == g, do: s + hi - lo + 1, else: s end)
        {merged, j + 1, count + good}
      end)
    count
  end

  defp merge([{a, g, _lo1, hi1}, {a, g, lo2, _hi2} | rest]), do: merge([{a, g, lo2, hi1} | rest])
  defp merge([first | rest]), do: [first | merge(rest)]
  defp merge([]), do: []
end
