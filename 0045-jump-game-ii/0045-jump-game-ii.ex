# Brute Force
#
# defmodule Solution do
#   @spec jump(nums :: [integer]) :: integer
#   def jump(nums) do
#     t = List.to_tuple(nums)
#     go(t, 0, tuple_size(t))
#   end
#
#   defp go(_t, i, n) when i >= n - 1, do: 0
#   defp go(t, i, n) do
#     Enum.reduce(1..elem(t, i)//1, 1_000_000_000, fn s, best -> min(best, 1 + go(t, i + s, n)) end)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec jump(nums :: [integer]) :: integer
#   def jump(nums) do
#     t = List.to_tuple(nums)
#     n = tuple_size(t)
#     dp =
#       Enum.reduce((n - 2)..0//-1, %{(n - 1) => 0}, fn i, dp ->
#         best =
#           Enum.reduce(1..min(elem(t, i), n - 1 - i)//1, 1_000_000_000, fn s, b ->
#             min(b, 1 + dp[i + s])
#           end)
#         Map.put(dp, i, best)
#       end)
#     dp[0]
#   end
# end

defmodule Solution do
  @spec jump(nums :: [integer]) :: integer
  def jump(nums) do
    {jumps, _, _} =
      nums
      |> Enum.drop(-1)
      |> Enum.with_index()
      |> Enum.reduce({0, 0, 0}, fn {x, i}, {jumps, stop, far} ->
        far = max(far, i + x)
        if i == stop, do: {jumps + 1, far, far}, else: {jumps, stop, far}
      end)
    jumps
  end
end
