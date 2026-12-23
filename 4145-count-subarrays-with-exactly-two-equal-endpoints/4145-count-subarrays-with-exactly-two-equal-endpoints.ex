# Brute Force
#
# defmodule Solution do
#   @spec count_subarrays(nums :: [integer]) :: integer
#   def count_subarrays(nums), do: go(nums, 0)
#
#   defp go([], c), do: c
#   defp go([h | t], c), do: go(t, if(Enum.member?(t, h), do: c + 1, else: c))
# end

defmodule Solution do
  @spec count_subarrays(nums :: [integer]) :: integer
  def count_subarrays(nums) do
    {count, _} =
      Enum.reduce(nums, {0, MapSet.new()}, fn x, {c, seen} ->
        if MapSet.member?(seen, x), do: {c + 1, seen}, else: {c, MapSet.put(seen, x)}
      end)
    count
  end
end
