# Brute Force
#
# defmodule Solution do
#   @spec rearrange_array(nums :: [integer], k :: integer) :: [integer]
#   def rearrange_array(nums, k) do
#     case build(nums, 0, k) do
#       nil -> []
#       order -> order
#     end
#   end
#
#   def build([], _sum, _k), do: []
#
#   def build(rest, sum, k) do
#     rest
#     |> Enum.with_index()
#     |> Enum.find_value(fn {x, i} ->
#       if sum + x == k do
#         nil
#       else
#         case build(List.delete_at(rest, i), sum + x, k) do
#           nil -> nil
#           tail -> [x | tail]
#         end
#       end
#     end)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec rearrange_array(nums :: [integer], k :: integer) :: [integer]
#   def rearrange_array(nums, k) do
#     a = Enum.sort(nums)
#     n = length(a)
#     arr = List.to_tuple(a)
#     swaps =
#       for i <- 0..(n - 1), j <- (i + 1)..(n - 1)//1 do
#         arr |> put_elem(i, elem(arr, j)) |> put_elem(j, elem(arr, i)) |> Tuple.to_list()
#       end
#     moves = for j <- 0..(n - 1), do: List.delete_at(a, j) ++ [Enum.at(a, j)]
#     Enum.find([a | swaps ++ moves], [], &valid?(&1, k))
#   end
#
#   def valid?(a, k) do
#     a
#     |> Enum.scan(&(&1 + &2))
#     |> Enum.all?(&(&1 != k))
#   end
# end

defmodule Solution do
  @spec rearrange_array(nums :: [integer], k :: integer) :: [integer]
  def rearrange_array(nums, k) do
    a = Enum.sort(nums)
    prefix = Enum.scan(a, &(&1 + &2))
    cond do
      List.last(prefix) == k -> []
      true ->
        case Enum.find_index(prefix, &(&1 == k)) do
          nil -> a
          i -> fix(a, i)
        end
    end
  end

  def fix(a, i) do
    v = Enum.at(a, i)
    later = a |> Enum.with_index() |> Enum.find(fn {x, j} -> j > i and x != v end)
    earlier = a |> Enum.with_index() |> Enum.find(fn {x, j} -> j < i and x != v end)
    cond do
      later != nil ->
        {w, j} = later
        a |> List.replace_at(i, w) |> List.replace_at(j, v)
      earlier != nil ->
        {w, j} = earlier
        List.delete_at(a, j) ++ [w]
      true ->
        []
    end
  end
end
