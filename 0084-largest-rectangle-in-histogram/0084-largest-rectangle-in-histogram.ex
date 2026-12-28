# Brute Force
#
# defmodule Solution do
#   @spec largest_rectangle_area(heights :: [integer]) :: integer
#   def largest_rectangle_area(heights) do
#     t = List.to_tuple(heights)
#     n = tuple_size(t)
#     Enum.reduce(0..(n - 1), 0, fn i, best ->
#       {_, b} =
#         Enum.reduce(i..(n - 1), {1_000_000_000, best}, fn j, {h, b} ->
#           h = min(h, elem(t, j))
#           {h, max(b, h * (j - i + 1))}
#         end)
#       b
#     end)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec largest_rectangle_area(heights :: [integer]) :: integer
#   def largest_rectangle_area(heights) do
#     t = List.to_tuple(heights)
#     n = tuple_size(t)
#     left = bounds(t, 0..(n - 1), -1)
#     right = bounds(t, (n - 1)..0//-1, n)
#     Enum.reduce(0..(n - 1), 0, fn i, best ->
#       max(best, elem(t, i) * (right[i] - left[i] - 1))
#     end)
#   end
#
#   defp bounds(t, range, default) do
#     {res, _} =
#       Enum.reduce(range, {%{}, []}, fn i, {res, st} ->
#         st = Enum.drop_while(st, fn x -> elem(t, x) >= elem(t, i) end)
#         b = if st == [], do: default, else: hd(st)
#         {Map.put(res, i, b), [i | st]}
#       end)
#     res
#   end
# end

defmodule Solution do
  @spec largest_rectangle_area(heights :: [integer]) :: integer
  def largest_rectangle_area(heights) do
    t = List.to_tuple(heights)
    n = tuple_size(t)
    {best, _} =
      Enum.reduce(0..n, {0, []}, fn i, {best, st} ->
        cur = if i == n, do: 0, else: elem(t, i)
        {best, st} = pop(t, i, cur, best, st)
        {best, [i | st]}
      end)
    best
  end

  defp pop(t, i, cur, best, [top | rest] = st) do
    if elem(t, top) >= cur do
      left = if rest == [], do: -1, else: hd(rest)
      pop(t, i, cur, max(best, elem(t, top) * (i - left - 1)), rest)
    else
      {best, st}
    end
  end
  defp pop(_t, _i, _cur, best, []), do: {best, []}
end
