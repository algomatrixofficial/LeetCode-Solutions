# Brute Force
#
# defmodule Solution do
#   @spec extremum_ratio_sum(nums :: [integer]) :: integer
#   def extremum_ratio_sum(nums), do: run(nums, 0)
#
#   defp run([], acc), do: acc
#   defp run([h | t] = l, acc) do
#     {_, _, s} =
#       Enum.reduce(l, {h, h, 0}, fn x, {mx, mn, s} ->
#         mx = max(mx, x)
#         mn = min(mn, x)
#         {mx, mn, s + div(mx, mn)}
#       end)
#     run(t, acc + s)
#   end
# end

defmodule Solution do
  import Bitwise

  @spec extremum_ratio_sum(nums :: [integer]) :: integer
  def extremum_ratio_sum(nums) do
    a = List.to_tuple(nums)
    n = tuple_size(a)
    sp = build([a], 1, n) |> List.to_tuple()
    pl = prev_smaller(Enum.to_list(0..(n - 1)), a, [], []) |> List.to_tuple()
    nr = prev_smaller(Enum.to_list((n - 1)..0//-1), a, [], []) |> Enum.reverse() |> List.to_tuple()
    Enum.reduce(0..(n - 1), 0, fn i, acc ->
      v = elem(a, i)
      l = elem(pl, i)
      r = case elem(nr, i) do
        -1 -> n
        x -> x
      end
      tot = (i - l) * (r - i)
      lmax = if i - 1 > l, do: rmax(sp, l + 1, i - 1), else: 0
      rmx = if r - 1 > i, do: rmax(sp, i + 1, r - 1), else: 0
      ctx = {sp, i, v, l, r, tot, lmax, rmx}
      loop(2 * v, max(lmax, rmx), i - 1, i + 1, acc + tot, ctx)
    end)
  end

  defp build([prev | _] = levels, j, n) do
    if (1 <<< j) > n do
      Enum.reverse(levels)
    else
      h = 1 <<< (j - 1)
      cur = for i <- 0..(n - (1 <<< j)), do: max(elem(prev, i), elem(prev, i + h))
      build([List.to_tuple(cur) | levels], j + 1, n)
    end
  end

  defp prev_smaller([], _a, _st, out), do: Enum.reverse(out)
  defp prev_smaller([i | rest], a, st, out) do
    st = Enum.drop_while(st, fn t -> elem(a, t) > elem(a, i) end)
    p = case st do
      [t | _] -> t
      [] -> -1
    end
    prev_smaller(rest, a, [i | st], [p | out])
  end

  defp ilog(x) when x < 2, do: 0
  defp ilog(x), do: 1 + ilog(x >>> 1)

  defp rmax(sp, l, r) do
    k = ilog(r - l + 1)
    t = elem(sp, k)
    max(elem(t, l), elem(t, r - (1 <<< k) + 1))
  end

  defp loop(x, top, _p, _q, acc, _ctx) when x > top, do: acc
  defp loop(x, top, p, q, acc, {sp, i, v, l, r, tot, lmax, rmx} = ctx) do
    {p, lp} = if x <= lmax, do: (np = left_up(sp, p, 0, l, x); {np, np}), else: {p, l}
    {q, rq} = if x <= rmx, do: (nq = right_up(sp, q, 0, r, x); {nq, nq}), else: {q, r}
    loop(x + v, top, p, q, acc + tot - (i - lp) * (rq - i), ctx)
  end

  defp left_up(sp, p, b, l, x) do
    s = p - (1 <<< b) + 1
    if s > l and elem(elem(sp, b), s) < x, do: left_up(sp, s - 1, b + 1, l, x), else: left_down(sp, p, b, l, x)
  end

  defp left_down(_sp, p, 0, _l, _x), do: p
  defp left_down(sp, p, b, l, x) do
    b = b - 1
    s = p - (1 <<< b) + 1
    p = if s > l and elem(elem(sp, b), s) < x, do: s - 1, else: p
    left_down(sp, p, b, l, x)
  end

  defp right_up(sp, q, b, r, x) do
    if q + (1 <<< b) - 1 < r and elem(elem(sp, b), q) < x, do: right_up(sp, q + (1 <<< b), b + 1, r, x), else: right_down(sp, q, b, r, x)
  end

  defp right_down(_sp, q, 0, _r, _x), do: q
  defp right_down(sp, q, b, r, x) do
    b = b - 1
    q = if q + (1 <<< b) - 1 < r and elem(elem(sp, b), q) < x, do: q + (1 <<< b), else: q
    right_down(sp, q, b, r, x)
  end
end
