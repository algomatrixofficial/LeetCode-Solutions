# Brute Force
#
# defmodule Solution do
#   @spec get_permutation(n :: integer, k :: integer) :: String.t
#   def get_permutation(n, k) do
#     Enum.to_list(1..n) |> perms() |> Enum.at(k - 1) |> Enum.join()
#   end
#
#   defp perms([]), do: [[]]
#   defp perms(list), do: for(x <- list, rest <- perms(list -- [x]), do: [x | rest])
# end

# Better Approach
#
# defmodule Solution do
#   @spec get_permutation(n :: integer, k :: integer) :: String.t
#   def get_permutation(n, k) do
#     {:found, p} = dfs(Enum.to_list(1..n), [], k)
#     p |> Enum.reverse() |> Enum.join()
#   end
#
#   defp dfs([], cur, 1), do: {:found, cur}
#   defp dfs([], _cur, k), do: {:skip, k - 1}
#   defp dfs(left, cur, k) do
#     Enum.reduce_while(left, {:skip, k}, fn d, {:skip, kk} ->
#       case dfs(left -- [d], [d | cur], kk) do
#         {:found, p} -> {:halt, {:found, p}}
#         {:skip, k2} -> {:cont, {:skip, k2}}
#       end
#     end)
#   end
# end

defmodule Solution do
  @spec get_permutation(n :: integer, k :: integer) :: String.t
  def get_permutation(n, k) do
    build(Enum.to_list(1..n), k - 1, n, [])
  end

  def build([], _k, _n, acc), do: acc |> Enum.reverse() |> Enum.join()

  def build(digits, k, n, acc) do
    f = fact(n - 1)
    idx = div(k, f)
    {d, rest} = List.pop_at(digits, idx)
    build(rest, rem(k, f), n - 1, [d | acc])
  end

  def fact(0), do: 1
  def fact(x), do: x * fact(x - 1)
end
