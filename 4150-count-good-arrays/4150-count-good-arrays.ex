# Brute Force
#
# defmodule Solution do
#   @spec count_good_arrays(nums :: [integer]) :: integer
#   def count_good_arrays(nums), do: go(nums, 0)
#
#   defp go([], _prev), do: 1
#   defp go([x | rest], prev) do
#     1..x
#     |> Enum.filter(&(prev == 0 or abs(&1 - prev) <= 1))
#     |> Enum.map(&go(rest, &1))
#     |> Enum.sum()
#     |> rem(1_000_000_007)
#   end
# end

defmodule Solution do
  @spec count_good_arrays(nums :: [integer]) :: integer
  def count_good_arrays([first | rest]) do
    m = 1_000_000_007
    start = List.to_tuple(for v <- 0..101, do: if(v >= 1 and v <= first, do: 1, else: 0))
    dp =
      Enum.reduce(rest, start, fn x, dp ->
        List.to_tuple(
          for v <- 0..101 do
            if v >= 1 and v <= x, do: rem(elem(dp, v - 1) + elem(dp, v) + elem(dp, v + 1), m), else: 0
          end
        )
      end)
    dp |> Tuple.to_list() |> Enum.sum() |> rem(m)
  end
end
