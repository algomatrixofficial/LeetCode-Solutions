# Brute Force
#
# defmodule Solution do
#   @spec sort_array(nums :: [integer], pre :: [integer], cost :: [integer]) :: integer
#   def sort_array(nums, pre, cost) do
#     states = explore([nums], MapSet.new([nums]), pre)
#     goal = Enum.sort(nums)
#     if MapSet.member?(states, goal) do
#       dist = relax(Map.new(states, &{&1, :infinity}) |> Map.put(nums, 0), states, Enum.zip(pre, cost))
#       dist[goal]
#     else
#       -1
#     end
#   end
#
#   def flip(s, p) do
#     {head, tail} = Enum.split(s, p)
#     Enum.reverse(head) ++ tail
#   end
#
#   def explore([], seen, _pre), do: seen
#
#   def explore([s | rest], seen, pre) do
#     new = pre |> Enum.map(&flip(s, &1)) |> Enum.reject(&MapSet.member?(seen, &1)) |> Enum.uniq()
#     explore(rest ++ new, Enum.reduce(new, seen, &MapSet.put(&2, &1)), pre)
#   end
#
#   def relax(dist, states, edges) do
#     {dist2, changed} =
#       Enum.reduce(states, {dist, false}, fn s, {dd, ch} ->
#         case dd[s] do
#           :infinity ->
#             {dd, ch}
#
#           d ->
#             Enum.reduce(edges, {dd, ch}, fn {p, c}, {d2, ch2} ->
#               t = flip(s, p)
#               if d + c < d2[t], do: {Map.put(d2, t, d + c), true}, else: {d2, ch2}
#             end)
#         end
#       end)
#     if changed, do: relax(dist2, states, edges), else: dist2
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec sort_array(nums :: [integer], pre :: [integer], cost :: [integer]) :: integer
#   def sort_array(nums, pre, cost) do
#     dijkstra(:gb_sets.singleton({0, nums}), %{nums => 0}, Enum.zip(pre, cost), Enum.sort(nums))
#   end
#
#   def dijkstra(pq, dist, edges, goal) do
#     if :gb_sets.is_empty(pq) do
#       -1
#     else
#       {{d, s}, pq2} = :gb_sets.take_smallest(pq)
#       cond do
#         s == goal ->
#           d
#
#         d > Map.fetch!(dist, s) ->
#           dijkstra(pq2, dist, edges, goal)
#
#         true ->
#           {pq3, dist3} =
#             Enum.reduce(edges, {pq2, dist}, fn {p, c}, {q, dd} ->
#               {head, tail} = Enum.split(s, p)
#               t = Enum.reverse(head) ++ tail
#               nd = d + c
#               if nd < Map.get(dd, t, :infinity) do
#                 {:gb_sets.add({nd, t}, q), Map.put(dd, t, nd)}
#               else
#                 {q, dd}
#               end
#             end)
#           dijkstra(pq3, dist3, edges, goal)
#       end
#     end
#   end
# end

defmodule Solution do
  import Bitwise

  @spec sort_array(nums :: [integer], pre :: [integer], cost :: [integer]) :: integer
  def sort_array(nums, pre, cost) do
    indexed = Enum.with_index(nums)
    start = Enum.reduce(indexed, 0, fn {v, i}, acc -> acc ||| v <<< (3 * i) end)
    goal = Enum.reduce(indexed, 0, fn {_, i}, acc -> acc ||| i <<< (3 * i) end)
    edges = Enum.zip(pre, cost)
    dijkstra(:gb_sets.singleton({0, start}), %{start => 0}, edges, goal)
  end

  def flip(s, p) do
    low = s &&& (1 <<< (3 * p)) - 1
    Enum.reduce(0..(p - 1), bxor(s, low), fn i, res ->
      res ||| (low >>> (3 * i) &&& 7) <<< (3 * (p - 1 - i))
    end)
  end

  def dijkstra(pq, dist, edges, goal) do
    if :gb_sets.is_empty(pq) do
      -1
    else
      {{d, s}, pq2} = :gb_sets.take_smallest(pq)
      cond do
        s == goal ->
          d

        d > Map.fetch!(dist, s) ->
          dijkstra(pq2, dist, edges, goal)

        true ->
          {pq3, dist3} =
            Enum.reduce(edges, {pq2, dist}, fn {p, c}, {q, dd} ->
              t = flip(s, p)
              nd = d + c
              if nd < Map.get(dd, t, :infinity) do
                {:gb_sets.add({nd, t}, q), Map.put(dd, t, nd)}
              else
                {q, dd}
              end
            end)
          dijkstra(pq3, dist3, edges, goal)
      end
    end
  end
end
