# Brute Force
#
# defmodule Solution do
#   @spec longest_mirror_subsequence(nums :: [integer]) :: integer
#   def longest_mirror_subsequence(nums) do
#     nums
#     |> subsequences()
#     |> Enum.filter(&(&1 != []))
#     |> Enum.filter(fn seq ->
#       half = div(length(seq), 2)
#       Enum.sum(Enum.take(seq, half)) == Enum.sum(Enum.take(seq, -half))
#     end)
#     |> Enum.map(&length/1)
#     |> Enum.max()
#   end
#
#   def subsequences([]), do: [[]]
#
#   def subsequences([x | rest]) do
#     tails = subsequences(rest)
#     Enum.map(tails, &[x | &1]) ++ tails
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec longest_mirror_subsequence(nums :: [integer]) :: integer
#   def longest_mirror_subsequence(nums) do
#     n = length(nums)
#     even =
#       for b <- 0..n, do: best_match(reach(Enum.take(nums, b)), reach(Enum.drop(nums, b)), 0)
#     odd =
#       for p <- 0..(n - 1), do: best_match(reach(Enum.take(nums, p)), reach(Enum.drop(nums, p + 1)), 1)
#     Enum.max([1 | even ++ odd])
#   end
#
#   def reach(arr) do
#     Enum.reduce(arr, MapSet.new([{0, 0}]), fn x, set ->
#       set
#       |> Enum.filter(fn {k, _} -> k < 25 end)
#       |> Enum.map(fn {k, s} -> {k + 1, s + x} end)
#       |> MapSet.new()
#       |> MapSet.union(set)
#     end)
#   end
#
#   def best_match(left, right, extra) do
#     left
#     |> MapSet.intersection(right)
#     |> Enum.map(fn {k, _} -> if k > 0, do: 2 * k + extra, else: 1 end)
#     |> Enum.max(fn -> 1 end)
#   end
# end

defmodule Solution do
  import Bitwise

  @spec longest_mirror_subsequence(nums :: [integer]) :: integer
  def longest_mirror_subsequence(nums) do
    n = length(nums)
    k = div(n, 2) + 1
    start = List.to_tuple([1 <<< 500 | List.duplicate(0, k - 1)])
    pre = nums |> Enum.scan(start, &extend(&1, &2, k)) |> then(&List.to_tuple([start | &1]))
    suf =
      nums
      |> Enum.reverse()
      |> Enum.scan(start, &extend(&1, &2, k))
      |> Enum.reverse()
      |> then(&List.to_tuple(&1 ++ [start]))
    even = for b <- 0..n, do: best(elem(pre, b), elem(suf, b), k, 0)
    odd = for p <- 0..(n - 1)//1, do: best(elem(pre, p), elem(suf, p + 1), k, 1)
    Enum.max([1 | even ++ odd])
  end

  def extend(x, row, k) do
    shifted = for j <- 1..(k - 1)//1, do: elem(row, j) ||| shift(elem(row, j - 1), x)
    List.to_tuple([elem(row, 0) | shifted])
  end

  def shift(bits, x) when x >= 0, do: bits <<< x
  def shift(bits, x), do: bits >>> -x

  def best(a, b, k, extra) do
    Enum.max([1 | for(j <- 1..(k - 1)//1, (elem(a, j) &&& elem(b, j)) != 0, do: 2 * j + extra)])
  end
end
