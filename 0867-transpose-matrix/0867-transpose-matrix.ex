# Brute Force
#
# defmodule Solution do
#   @spec transpose(matrix :: [[integer]]) :: [[integer]]
#   def transpose(matrix) do
#     n = length(hd(matrix))
#
#     for col <- 0..(n - 1) do
#       for row <- matrix, {v, j} <- Enum.with_index(row), j == col, do: v
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec transpose(matrix :: [[integer]]) :: [[integer]]
#   def transpose(matrix) do
#     n = length(hd(matrix))
#     for j <- 0..(n - 1), do: Enum.map(matrix, &Enum.at(&1, j))
#   end
# end

defmodule Solution do
  @spec transpose(matrix :: [[integer]]) :: [[integer]]
  def transpose(matrix) do
    matrix |> Enum.zip() |> Enum.map(&Tuple.to_list/1)
  end
end
