# Brute Force
#
# defmodule Solution do
#   @spec my_pow(x :: float, n :: integer) :: float
#   def my_pow(x, n) when n < 0, do: my_pow(1 / x, -n)
#   def my_pow(x, n), do: Enum.reduce(1..n//1, 1.0, fn _, acc -> acc * x end)
# end

# Better Approach
#
# defmodule Solution do
#   @spec my_pow(x :: float, n :: integer) :: float
#   def my_pow(x, n) when n < 0, do: 1 / my_pow(x, -n)
#   def my_pow(_x, 0), do: 1.0
#   def my_pow(x, n) do
#     half = my_pow(x, div(n, 2))
#     if rem(n, 2) == 1, do: half * half * x, else: half * half
#   end
# end

defmodule Solution do
  @spec my_pow(x :: float, n :: integer) :: float
  def my_pow(x, n) when n < 0 do
    try do
      1 / loop(x * 1.0, -n, 1.0)
    rescue
      ArithmeticError -> 0.0
    end
  end

  def my_pow(x, n), do: loop(x * 1.0, n, 1.0)

  def loop(_x, 0, acc), do: acc

  def loop(x, e, acc) do
    acc = if rem(e, 2) == 1, do: acc * x, else: acc
    if e > 1, do: loop(x * x, div(e, 2), acc), else: acc
  end
end
