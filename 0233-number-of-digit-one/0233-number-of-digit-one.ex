# Brute Force
#
# defmodule Solution do
#   @spec count_digit_one(n :: integer) :: integer
#   def count_digit_one(n) do
#     Enum.reduce(1..n//1, 0, fn i, acc -> acc + (Integer.digits(i) |> Enum.count(&(&1 == 1))) end)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec count_digit_one(n :: integer) :: integer
#   def count_digit_one(n) when n <= 0, do: 0
#   def count_digit_one(n) when n < 10, do: 1
#   def count_digit_one(n) do
#     p = Integer.pow(10, length(Integer.digits(n)) - 1)
#     first = div(n, p)
#     rest = rem(n, p)
#     lead = if first == 1, do: rest + 1, else: p
#     lead + first * count_digit_one(p - 1) + count_digit_one(rest)
#   end
# end

defmodule Solution do
  @spec count_digit_one(n :: integer) :: integer
  def count_digit_one(n), do: loop(n, 1, 0)

  def loop(n, m, acc) when m > n, do: acc

  def loop(n, m, acc) do
    a = div(n, m)
    b = rem(n, m)
    extra = if rem(a, 10) == 1, do: b + 1, else: 0
    loop(n, m * 10, acc + div(a + 8, 10) * m + extra)
  end
end
