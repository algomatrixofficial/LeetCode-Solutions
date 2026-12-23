# Brute Force
#
# defmodule Solution do
#   @spec max_score(events :: [[integer]], transition_cost :: [[integer]], decay :: [integer]) :: integer
#   def max_score(events, transition_cost, decay) do
#     ev = events |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     tc = transition_cost |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
#     dc = List.to_tuple(decay)
#     0..2 |> Enum.map(&(elem(elem(ev, 0), &1) + go(ev, tc, dc, 1, &1, 1))) |> Enum.max()
#   end
#
#   defp go(ev, _tc, _dc, i, _s, _run) when i == tuple_size(ev), do: 0
#   defp go(ev, tc, dc, i, s, run) do
#     0..2
#     |> Enum.map(fn c ->
#       pen = if c == s, do: elem(dc, c) * run, else: elem(elem(tc, s), c)
#       elem(elem(ev, i), c) - pen + go(ev, tc, dc, i + 1, c, if(c == s, do: run + 1, else: 1))
#     end)
#     |> Enum.max()
#   end
# end

defmodule Solution do
  @spec max_score(events :: [[integer]], transition_cost :: [[integer]], decay :: [integer]) :: integer
  def max_score([first | rest], transition_cost, decay) do
    tc = transition_cost |> Enum.map(&List.to_tuple/1) |> List.to_tuple()
    dc = List.to_tuple(decay)
    start = first |> Enum.map(&[&1]) |> List.to_tuple()
    final =
      rest
      |> Enum.reduce(start, fn ev, rows ->
        evt = List.to_tuple(ev)
        mx = rows |> Tuple.to_list() |> Enum.map(&Enum.max/1) |> List.to_tuple()
        0..2
        |> Enum.map(fn s ->
          e = elem(evt, s)
          d = elem(dc, s)
          stay = rows |> elem(s) |> Enum.with_index(1) |> Enum.map(fn {v, k} -> v - d * k + e end)
          sw = 0..2 |> Enum.reject(&(&1 == s)) |> Enum.map(&(elem(mx, &1) - elem(elem(tc, &1), s))) |> Enum.max()
          [sw + e | stay]
        end)
        |> List.to_tuple()
      end)
    final |> Tuple.to_list() |> Enum.map(&Enum.max/1) |> Enum.max()
  end
end
