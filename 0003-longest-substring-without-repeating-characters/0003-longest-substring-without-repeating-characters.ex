# Brute Force
#
# defmodule Solution do
#   @spec length_of_longest_substring(s :: String.t) :: integer
#   def length_of_longest_substring(s) do
#     chars = String.to_charlist(s)
#     n = length(chars)
#     Enum.reduce(0..(n - 1)//1, 0, fn left, longest ->
#       len =
#         chars
#         |> Enum.drop(left)
#         |> Enum.reduce_while(MapSet.new(), fn c, seen ->
#           if MapSet.member?(seen, c), do: {:halt, seen}, else: {:cont, MapSet.put(seen, c)}
#         end)
#         |> MapSet.size()
#       max(longest, len)
#     end)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec length_of_longest_substring(s :: String.t) :: integer
#   def length_of_longest_substring(s) do
#     t = s |> String.to_charlist() |> List.to_tuple()
#     {_, _, longest} =
#       Enum.reduce(0..(tuple_size(t) - 1)//1, {MapSet.new(), 0, 0}, fn right, {seen, left, longest} ->
#         {seen, left} = shrink(t, elem(t, right), seen, left)
#         {MapSet.put(seen, elem(t, right)), left, max(longest, right - left + 1)}
#       end)
#     longest
#   end
#
#   defp shrink(t, c, seen, left) do
#     if MapSet.member?(seen, c),
#       do: shrink(t, c, MapSet.delete(seen, elem(t, left)), left + 1),
#       else: {seen, left}
#   end
# end

defmodule Solution do
  @spec length_of_longest_substring(s :: String.t) :: integer
  def length_of_longest_substring(s) do
    {_, _, longest} =
      s
      |> String.to_charlist()
      |> Enum.with_index()
      |> Enum.reduce({%{}, 0, 0}, fn {c, right}, {last, left, longest} ->
        prev = Map.get(last, c, -1)
        left = if prev >= left, do: prev + 1, else: left
        {Map.put(last, c, right), left, max(longest, right - left + 1)}
      end)
    longest
  end
end
