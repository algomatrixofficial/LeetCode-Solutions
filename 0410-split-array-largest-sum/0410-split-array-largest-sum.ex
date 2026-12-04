# Brute Force
#
# defmodule Solution do
#   @spec split_array(nums :: [integer], k :: integer) :: integer
#   def split_array(nums, 1), do: Enum.sum(nums)
#   def split_array(nums, k) do
#     n = length(nums)
#     1..(n - k + 1)
#     |> Enum.map(fn cut ->
#       {left, right} = Enum.split(nums, cut)
#       max(Enum.sum(left), split_array(right, k - 1))
#     end)
#     |> Enum.min()
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec split_array(nums :: [integer], k :: integer) :: integer
#   def split_array(nums, k) do
#     n = length(nums)
#     pre = nums |> Enum.scan(&+/2) |> List.insert_at(0, 0) |> List.to_tuple()
#     inf = 1 <<< 60
#     dp0 = %{{0, 0} => 0}
#     dp =
#       Enum.reduce(1..k, dp0, fn p, dp ->
#         Enum.reduce(1..n, dp, fn i, dp ->
#           best =
#             (p - 1)..(i - 1)//1
#             |> Enum.map(fn j ->
#               case Map.get(dp, {p - 1, j}) do
#                 nil -> inf
#                 v -> max(v, elem(pre, i) - elem(pre, j))
#               end
#             end)
#             |> Enum.min(fn -> inf end)
#           if best < inf, do: Map.put(dp, {p, i}, best), else: dp
#         end)
#       end)
#     Map.get(dp, {k, n})
#   end
# end

defmodule Solution do
  @spec split_array(nums :: [integer], k :: integer) :: integer
  def split_array(nums, k), do: search(nums, k, Enum.max(nums), Enum.sum(nums))

  def search(_nums, _k, lo, hi) when lo >= hi, do: lo

  def search(nums, k, lo, hi) do
    mid = div(lo + hi, 2)
    if can_split(nums, k, mid), do: search(nums, k, lo, mid), else: search(nums, k, mid + 1, hi)
  end

  def can_split(nums, k, limit) do
    {parts, _} =
      Enum.reduce(nums, {1, 0}, fn x, {parts, sum} ->
        if sum + x > limit, do: {parts + 1, x}, else: {parts, sum + x}
      end)
    parts <= k
  end
end
