# Brute Force
#
# defmodule Solution do
#   @spec find_permutation_difference(s :: String.t, t :: String.t) :: integer
#   def find_permutation_difference(s, t) do
#     tl = t |> String.to_charlist() |> Enum.with_index()
#     {total, _} =
#       s
#       |> String.to_charlist()
#       |> Enum.with_index()
#       |> Enum.reduce({0, tl}, fn {c, i}, {acc, rest} ->
#         {_, j} = Enum.find(rest, fn {d, _} -> d == c end)
#         {acc + abs(i - j), List.keydelete(rest, c, 0)}
#       end)
#     total
#   end
# end

defmodule Solution do
  @spec find_permutation_difference(s :: String.t, t :: String.t) :: integer
  def find_permutation_difference(s, t) do
    group = fn str ->
      str
      |> :binary.bin_to_list()
      |> Enum.with_index()
      |> Enum.group_by(fn {c, _} -> c end, fn {_, i} -> i end)
    end
    gs = group.(s)
    gt = group.(t)
    Enum.reduce(gs, 0, fn {c, ps}, acc ->
      Enum.zip(ps, Map.fetch!(gt, c))
      |> Enum.reduce(acc, fn {i, j}, a -> a + abs(i - j) end)
    end)
  end
end
