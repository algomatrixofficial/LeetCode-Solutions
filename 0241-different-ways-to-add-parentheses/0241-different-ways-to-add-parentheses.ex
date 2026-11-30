# Brute Force
#
# defmodule Solution do
#   @spec diff_ways_to_compute(expression :: String.t) :: [integer]
#   def diff_ways_to_compute(expression) do
#     chars = String.graphemes(expression)
#     res =
#       for {c, i} <- Enum.with_index(chars), c in ["+", "-", "*"],
#           a <- diff_ways_to_compute(String.slice(expression, 0, i)),
#           b <- diff_ways_to_compute(String.slice(expression, (i + 1)..-1//1)) do
#         apply_op(c, a, b)
#       end
#     if res == [], do: [String.to_integer(expression)], else: res
#   end
#
#   defp apply_op("+", a, b), do: a + b
#   defp apply_op("-", a, b), do: a - b
#   defp apply_op("*", a, b), do: a * b
# end

# Better Approach
#
# defmodule Solution do
#   @spec diff_ways_to_compute(expression :: String.t) :: [integer]
#   def diff_ways_to_compute(expression) do
#     {res, _} = solve(expression, %{})
#     res
#   end
#
#   defp solve(e, memo) do
#     case Map.fetch(memo, e) do
#       {:ok, v} -> {v, memo}
#       :error ->
#         {res, memo} =
#           e
#           |> String.graphemes()
#           |> Enum.with_index()
#           |> Enum.filter(fn {c, _} -> c in ["+", "-", "*"] end)
#           |> Enum.reduce({[], memo}, fn {c, i}, {acc, m} ->
#             {left, m} = solve(String.slice(e, 0, i), m)
#             {right, m} = solve(String.slice(e, (i + 1)..-1//1), m)
#             {acc ++ for(a <- left, b <- right, do: apply_op(c, a, b)), m}
#           end)
#         res = if res == [], do: [String.to_integer(e)], else: res
#         {res, Map.put(memo, e, res)}
#     end
#   end
#
#   defp apply_op("+", a, b), do: a + b
#   defp apply_op("-", a, b), do: a - b
#   defp apply_op("*", a, b), do: a * b
# end

defmodule Solution do
  @spec diff_ways_to_compute(expression :: String.t) :: [integer]
  def diff_ways_to_compute(expression) do
    tokens = Regex.scan(~r/\d+|[-+*]/, expression) |> List.flatten()
    nums = tokens |> Enum.take_every(2) |> Enum.map(&String.to_integer/1) |> List.to_tuple()
    ops = tokens |> Enum.drop(1) |> Enum.take_every(2) |> List.to_tuple()
    n = tuple_size(nums)
    base = for i <- 0..(n - 1), into: %{}, do: {{i, i}, [elem(nums, i)]}
    dp =
      Enum.reduce(2..n//1, base, fn len, dp ->
        Enum.reduce(0..(n - len)//1, dp, fn i, dp ->
          j = i + len - 1
          vals =
            for k <- i..(j - 1), a <- dp[{i, k}], b <- dp[{k + 1, j}] do
              apply_op(elem(ops, k), a, b)
            end
          Map.put(dp, {i, j}, vals)
        end)
      end)
    dp[{0, n - 1}]
  end

  def apply_op("+", a, b), do: a + b
  def apply_op("-", a, b), do: a - b
  def apply_op("*", a, b), do: a * b
end
