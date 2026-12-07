# Brute Force
#
# defmodule Solution do
#   @spec min_operations(nums :: [integer]) :: integer
#   def min_operations(nums), do: fix(nums, 0)
#
#   def fix(a, ops) do
#     half = div(length(a), 2)
#     mismatch =
#       Enum.zip(Enum.take(a, half), a |> Enum.reverse() |> Enum.take(half))
#       |> Enum.find(fn {x, y} -> x != y end)
#     case mismatch do
#       nil -> ops
#       {x, y} -> fix(Enum.map(a, &if(&1 == x, do: y, else: &1)), ops + 1)
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec min_operations(nums :: [integer]) :: integer
#   def min_operations(nums) do
#     half = div(length(nums), 2)
#     adj =
#       Enum.zip(Enum.take(nums, half), nums |> Enum.reverse() |> Enum.take(half))
#       |> Enum.reject(fn {x, y} -> x == y end)
#       |> Enum.reduce(%{}, fn {x, y}, acc ->
#         acc |> Map.update(x, [y], &[y | &1]) |> Map.update(y, [x], &[x | &1])
#       end)
#     {ops, _} =
#       Enum.reduce(Map.keys(adj), {0, MapSet.new()}, fn start, {ops, seen} ->
#         if MapSet.member?(seen, start) do
#           {ops, seen}
#         else
#           {size, seen2} = dfs([start], MapSet.put(seen, start), adj, 0)
#           {ops + size - 1, seen2}
#         end
#       end)
#     ops
#   end
#
#   def dfs([], seen, _adj, size), do: {size, seen}
#
#   def dfs([v | stack], seen, adj, size) do
#     {stack2, seen2} =
#       Enum.reduce(adj[v], {stack, seen}, fn w, {st, sn} ->
#         if MapSet.member?(sn, w), do: {st, sn}, else: {[w | st], MapSet.put(sn, w)}
#       end)
#     dfs(stack2, seen2, adj, size + 1)
#   end
# end

defmodule Solution do
  @spec min_operations(nums :: [integer]) :: integer
  def min_operations(nums) do
    half = div(length(nums), 2)
    {_, ops} =
      Enum.zip(Enum.take(nums, half), nums |> Enum.reverse() |> Enum.take(half))
      |> Enum.reduce({%{}, 0}, fn {x, y}, {parent, ops} ->
        {a, p1} = find(parent, x)
        {b, p2} = find(p1, y)
        if a == b, do: {p2, ops}, else: {Map.put(p2, a, b), ops + 1}
      end)
    ops
  end

  def find(parent, x) do
    case Map.get(parent, x, x) do
      ^x ->
        {x, parent}

      p ->
        {root, parent2} = find(parent, p)
        {root, Map.put(parent2, x, root)}
    end
  end
end
