# Brute Force
#
# defmodule Solution do
#   @spec extremum_ratio_sum(nums :: [integer]) :: float
#   def extremum_ratio_sum(nums) do
#     t = List.to_tuple(nums)
#     n = tuple_size(t)
#     for i <- 0..(n - 1), j <- i..(n - 1), reduce: 0.0 do
#       acc ->
#         {mn, mx} = i..j |> Enum.map(&elem(t, &1)) |> Enum.min_max()
#         acc + mx / mn
#     end
#   end
# end

defmodule Solution do
  @spec extremum_ratio_sum(nums :: [integer]) :: float
  def extremum_ratio_sum(nums) do
    t = List.to_tuple(nums)
    n = tuple_size(t)
    Enum.reduce(0..(n - 1), 0.0, fn i, acc ->
      {_, _, s} =
        Enum.reduce(i..(n - 1), {elem(t, i), elem(t, i), 0.0}, fn j, {mx, mn, s} ->
          mx = max(mx, elem(t, j))
          mn = min(mn, elem(t, j))
          {mx, mn, s + mx / mn}
        end)
      acc + s
    end)
  end
end
