# Brute Force
#
# defmodule Solution do
#   import Bitwise
#
#   @spec min_steps_to_target(grid :: [[integer]], target :: [integer]) :: integer
#   def min_steps_to_target(grid, [tr, tc]) do
#     g = grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     m = tuple_size(g)
#     n = tuple_size(elem(g, 0))
#     results =
#       for r <- 0..(m - 1), c <- 0..(n - 1), entrance?(elem(elem(g, r), c), r, c, m, n) do
#         start = r * n + c
#         bfs(:queue.from_list([start]), %{start => 1}, g, m, n, tr * n + tc)
#       end
#     case Enum.filter(results, &(&1 != -1)) do
#       [] -> -1
#       found -> Enum.min(found)
#     end
#   end
#
#   def entrance?(v, r, c, m, n) do
#     (r == 0 and (v &&& 1) != 0) or (c == n - 1 and (v &&& 2) != 0) or
#       (r == m - 1 and (v &&& 4) != 0) or (c == 0 and (v &&& 8) != 0)
#   end
#
#   def bfs(q, dist, g, m, n, goal) do
#     case :queue.out(q) do
#       {:empty, _} ->
#         -1
#
#       {{:value, cur}, q2} ->
#         d = dist[cur]
#         if cur == goal do
#           d
#         else
#           r = div(cur, n)
#           c = rem(cur, n)
#           v = elem(elem(g, r), c)
#           {q3, dist3} =
#             Enum.reduce(0..3, {q2, dist}, fn k, {qq, dd} ->
#               nr = r + elem({-1, 0, 1, 0}, k)
#               nc = c + elem({0, 1, 0, -1}, k)
#               if (v >>> k &&& 1) == 1 and nr >= 0 and nr < m and nc >= 0 and nc < n and
#                    not Map.has_key?(dd, nr * n + nc) do
#                 {:queue.in(nr * n + nc, qq), Map.put(dd, nr * n + nc, d + 1)}
#               else
#                 {qq, dd}
#               end
#             end)
#           bfs(q3, dist3, g, m, n, goal)
#         end
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   import Bitwise
#
#   @spec min_steps_to_target(grid :: [[integer]], target :: [integer]) :: integer
#   def min_steps_to_target(grid, [tr, tc]) do
#     g = grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     m = tuple_size(g)
#     n = tuple_size(elem(g, 0))
#     start = tr * n + tc
#     dist = flood(:queue.from_list([start]), :array.set(start, 0, :array.new(m * n, default: -1)), g, m, n)
#     candidates =
#       for r <- 0..(m - 1), c <- 0..(n - 1), entrance?(elem(elem(g, r), c), r, c, m, n),
#           :array.get(r * n + c, dist) != -1,
#           do: :array.get(r * n + c, dist) + 1
#     if candidates == [], do: -1, else: Enum.min(candidates)
#   end
#
#   def entrance?(v, r, c, m, n) do
#     (r == 0 and (v &&& 1) != 0) or (c == n - 1 and (v &&& 2) != 0) or
#       (r == m - 1 and (v &&& 4) != 0) or (c == 0 and (v &&& 8) != 0)
#   end
#
#   def flood(q, dist, g, m, n) do
#     case :queue.out(q) do
#       {:empty, _} ->
#         dist
#
#       {{:value, cur}, q2} ->
#         d = :array.get(cur, dist)
#         r = div(cur, n)
#         c = rem(cur, n)
#         v = elem(elem(g, r), c)
#         {q3, dist3} =
#           Enum.reduce(0..3, {q2, dist}, fn k, {qq, dd} ->
#             nr = r + elem({-1, 0, 1, 0}, k)
#             nc = c + elem({0, 1, 0, -1}, k)
#             if (v >>> k &&& 1) == 1 and nr >= 0 and nr < m and nc >= 0 and nc < n and
#                  :array.get(nr * n + nc, dd) == -1 do
#               {:queue.in(nr * n + nc, qq), :array.set(nr * n + nc, d + 1, dd)}
#             else
#               {qq, dd}
#             end
#           end)
#         flood(q3, dist3, g, m, n)
#     end
#   end
# end

defmodule Solution do
  import Bitwise

  @spec min_steps_to_target(grid :: [[integer]], target :: [integer]) :: integer
  def min_steps_to_target(grid, [tr, tc]) do
    g = grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
    m = tuple_size(g)
    n = tuple_size(elem(g, 0))
    starts =
      for r <- 0..(m - 1), c <- 0..(n - 1), entrance?(elem(elem(g, r), c), r, c, m, n), do: r * n + c
    dist = Enum.reduce(starts, :array.new(m * n, default: -1), fn i, a -> :array.set(i, 1, a) end)
    bfs(:queue.from_list(starts), dist, g, m, n, tr * n + tc)
  end

  def entrance?(v, r, c, m, n) do
    (r == 0 and (v &&& 1) != 0) or (c == n - 1 and (v &&& 2) != 0) or
      (r == m - 1 and (v &&& 4) != 0) or (c == 0 and (v &&& 8) != 0)
  end

  def bfs(q, dist, g, m, n, goal) do
    case :queue.out(q) do
      {:empty, _} ->
        -1

      {{:value, cur}, q2} ->
        d = :array.get(cur, dist)
        if cur == goal do
          d
        else
          r = div(cur, n)
          c = rem(cur, n)
          v = elem(elem(g, r), c)
          {q3, dist3} =
            Enum.reduce(0..3, {q2, dist}, fn k, {qq, dd} ->
              nr = r + elem({-1, 0, 1, 0}, k)
              nc = c + elem({0, 1, 0, -1}, k)
              if (v >>> k &&& 1) == 1 and nr >= 0 and nr < m and nc >= 0 and nc < n and
                   :array.get(nr * n + nc, dd) == -1 do
                {:queue.in(nr * n + nc, qq), :array.set(nr * n + nc, d + 1, dd)}
              else
                {qq, dd}
              end
            end)
          bfs(q3, dist3, g, m, n, goal)
        end
    end
  end
end
