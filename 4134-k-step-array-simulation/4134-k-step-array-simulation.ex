# Brute Force
#
# defmodule Solution do
#   @spec simulate_array(nums :: [integer], k :: integer) :: [integer]
#   def simulate_array(nums, k) do
#     Enum.reduce(1..k, nums, fn _, a ->
#       t = List.to_tuple(a)
#       n = tuple_size(t)
#       for i <- 0..(n - 1) do
#         v = elem(t, i)
#         up = if i > 0 and v > elem(t, i - 1), do: 1, else: 0
#         down = if i < n - 1 and v <= elem(t, i + 1), do: 1, else: 0
#         v + up - down
#       end
#     end)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec simulate_array(nums :: [integer], k :: integer) :: [integer]
#   def simulate_array(nums, k) do
#     Enum.reduce(1..k, nums, fn _, a -> step(nil, a) end)
#   end
#
#   def step(_prev, []), do: []
#
#   def step(prev, [cur | rest]) do
#     up = if prev != nil and cur > prev, do: 1, else: 0
#     down =
#       case rest do
#         [next | _] when cur <= next -> 1
#         _ -> 0
#       end
#     [cur + up - down | step(cur, rest)]
#   end
# end

defmodule Solution do
  @spec simulate_array(nums :: [integer], k :: integer) :: [integer]
  def simulate_array(nums, k) do
    Enum.reduce(1..k, nums, fn _, a ->
      [first | _] = a
      a
      |> Enum.zip(tl(a) ++ [nil])
      |> Enum.map_reduce(first, fn {cur, next}, prev ->
        up = if cur > prev, do: 1, else: 0
        down = if next != nil and cur <= next, do: 1, else: 0
        {cur + up - down, cur}
      end)
      |> elem(0)
    end)
  end
end
