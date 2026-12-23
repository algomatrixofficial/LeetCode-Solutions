# Brute Force
#
# defmodule Solution do
#   @spec all_possible_fbt(n :: integer) :: [TreeNode.t() | nil]
#   def all_possible_fbt(n) when rem(n, 2) == 0, do: []
#   def all_possible_fbt(1), do: [%TreeNode{val: 0}]
#
#   def all_possible_fbt(n) do
#     for left <- 1..(n - 2)//2,
#         l <- all_possible_fbt(left),
#         r <- all_possible_fbt(n - 1 - left),
#         do: %TreeNode{val: 0, left: l, right: r}
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec all_possible_fbt(n :: integer) :: [TreeNode.t() | nil]
#   def all_possible_fbt(n) do
#     {res, _} = build(n, %{})
#     res
#   end
#
#   defp build(n, memo) when rem(n, 2) == 0, do: {[], memo}
#   defp build(1, memo), do: {[%TreeNode{val: 0}], memo}
#
#   defp build(n, memo) do
#     case Map.fetch(memo, n) do
#       {:ok, v} ->
#         {v, memo}
#
#       :error ->
#         {res, memo} =
#           Enum.reduce(1..(n - 2)//2, {[], memo}, fn left, {acc, memo} ->
#             {ls, memo} = build(left, memo)
#             {rs, memo} = build(n - 1 - left, memo)
#             {acc ++ for(l <- ls, r <- rs, do: %TreeNode{val: 0, left: l, right: r}), memo}
#           end)
#
#         {res, Map.put(memo, n, res)}
#     end
#   end
# end

defmodule Solution do
  @spec all_possible_fbt(n :: integer) :: [TreeNode.t() | nil]
  def all_possible_fbt(n) when rem(n, 2) == 0, do: []

  def all_possible_fbt(n) do
    dp =
      Enum.reduce(3..n//2, %{1 => [%TreeNode{val: 0}]}, fn size, dp ->
        trees =
          for left <- 1..(size - 2)//2,
              l <- dp[left],
              r <- dp[size - 1 - left],
              do: %TreeNode{val: 0, left: l, right: r}

        Map.put(dp, size, trees)
      end)

    dp[n]
  end
end
