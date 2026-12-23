# Brute Force
#
# defmodule Solution do
#   @spec extremum_ratio_sum(nums :: [integer]) :: integer
#   def extremum_ratio_sum(nums) do
#     t = List.to_tuple(nums)
#     n = tuple_size(t)
#     Enum.reduce(0..(n - 1), 0, fn i, acc ->
#       {_, _, s} =
#         Enum.reduce(i..(n - 1), {elem(t, i), elem(t, i), 0}, fn j, {mx, mn, s} ->
#           mx = max(mx, elem(t, j))
#           mn = min(mn, elem(t, j))
#           {mx, mn, s + div(mn, mx)}
#         end)
#       acc + s
#     end)
#   end
# end

defmodule Solution do
  @spec extremum_ratio_sum(nums :: [integer]) :: integer
  def extremum_ratio_sum(nums) do
    {total, _, _} =
      Enum.reduce(nums, {0, 0, nil}, fn x, {total, run, prev} ->
        run = if x == prev, do: run + 1, else: 1
        {total + run, run, x}
      end)
    total
  end
end
