# Brute Force
#
# defmodule Solution do
#   @spec unique_paths_with_obstacles(obstacle_grid :: [[integer]]) :: integer
#   def unique_paths_with_obstacles(obstacle_grid) do
#     g = obstacle_grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     paths(g, tuple_size(g), tuple_size(elem(g, 0)), 0, 0)
#   end
#
#   def paths(g, m, n, i, j) do
#     cond do
#       i >= m or j >= n -> 0
#       elem(elem(g, i), j) == 1 -> 0
#       i == m - 1 and j == n - 1 -> 1
#       true -> paths(g, m, n, i + 1, j) + paths(g, m, n, i, j + 1)
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec unique_paths_with_obstacles(obstacle_grid :: [[integer]]) :: integer
#   def unique_paths_with_obstacles(obstacle_grid) do
#     g = obstacle_grid |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     {ans, _} = paths(g, tuple_size(g), tuple_size(elem(g, 0)), 0, 0, %{})
#     ans
#   end
#
#   def paths(g, m, n, i, j, memo) do
#     cond do
#       i >= m or j >= n -> {0, memo}
#       elem(elem(g, i), j) == 1 -> {0, memo}
#       i == m - 1 and j == n - 1 -> {1, memo}
#       Map.has_key?(memo, {i, j}) -> {memo[{i, j}], memo}
#       true ->
#         {down, memo} = paths(g, m, n, i + 1, j, memo)
#         {right, memo} = paths(g, m, n, i, j + 1, memo)
#         {down + right, Map.put(memo, {i, j}, down + right)}
#     end
#   end
# end

defmodule Solution do
  @spec unique_paths_with_obstacles(obstacle_grid :: [[integer]]) :: integer
  def unique_paths_with_obstacles(obstacle_grid) do
    n = length(hd(obstacle_grid))
    start = [1 | List.duplicate(0, n - 1)]

    obstacle_grid
    |> Enum.reduce(start, fn row, dp ->
      {new_dp, _} =
        Enum.zip(row, dp)
        |> Enum.map_reduce(0, fn {cell, up}, left ->
          v = if cell == 1, do: 0, else: up + left
          {v, v}
        end)

      new_dp
    end)
    |> List.last()
  end
end
