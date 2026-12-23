# Brute Force
#
# defmodule Solution do
#   @spec extremum_ratio_sum(nums :: [integer]) :: float
#   def extremum_ratio_sum(nums), do: run(nums, 0.0)
#
#   defp run([], acc), do: acc
#   defp run([h | t] = l, acc) do
#     {_, _, s} =
#       Enum.reduce(l, {h, h, 0.0}, fn x, {mx, mn, s} ->
#         mx = max(mx, x)
#         mn = min(mn, x)
#         {mx, mn, s + mx / mn}
#       end)
#     run(t, acc + s)
#   end
# end

defmodule Solution do
  @spec extremum_ratio_sum(nums :: [integer]) :: float
  def extremum_ratio_sum(nums) do
    a = List.to_tuple(nums)
    solve(a, 0, tuple_size(a) - 1)
  end

  defp solve(_a, lo, hi) when lo == hi, do: 1.0
  defp solve(a, lo, hi) do
    mid = div(lo + hi, 2)
    base = solve(a, lo, mid) + solve(a, mid + 1, hi)
    {rows, _} =
      Enum.map_reduce((mid + 1)..hi, {0, nil, 0.0, 0.0, 0.0}, fn j, {cx, cn, sx, si, sr} ->
        v = elem(a, j)
        cx = max(cx, v)
        cn = if cn == nil, do: v, else: min(cn, v)
        sx = sx + cx
        si = si + 1 / cn
        sr = sr + cx / cn
        {{cx, cn, sx, si, sr}, {cx, cn, sx, si, sr}}
      end)
    r = List.to_tuple(rows)
    m = tuple_size(r)
    pre = fn k, f -> if k == 0, do: 0.0, else: elem(elem(r, k - 1), f) end
    tail = pre.(m, 4)
    {res, _} =
      Enum.reduce(mid..lo//-1, {base, {0, nil, 0, 0}}, fn i, {res, {lx, ln, p1, p2}} ->
        v = elem(a, i)
        lx = max(lx, v)
        ln = if ln == nil, do: v, else: min(ln, v)
        p1 = adv(p1, m, fn k -> elem(elem(r, k), 0) <= lx end)
        p2 = adv(p2, m, fn k -> elem(elem(r, k), 1) >= ln end)
        x = min(p1, p2)
        y = max(p1, p2)
        mid_part = if p1 < p2, do: (pre.(y, 2) - pre.(x, 2)) / ln, else: lx * (pre.(y, 3) - pre.(x, 3))
        {res + x * lx / ln + mid_part + tail - pre.(y, 4), {lx, ln, p1, p2}}
      end)
    res
  end

  defp adv(k, m, ok) do
    if k < m and ok.(k), do: adv(k + 1, m, ok), else: k
  end
end
