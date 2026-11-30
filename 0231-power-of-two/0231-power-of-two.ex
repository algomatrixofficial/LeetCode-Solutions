# Brute Force
#
# defmodule Solution do
#   @spec is_power_of_two(n :: integer) :: boolean
#   def is_power_of_two(n) when n <= 0, do: false
#   def is_power_of_two(n), do: strip(n) == 1
#
#   defp strip(n) when rem(n, 2) == 0, do: strip(div(n, 2))
#   defp strip(n), do: n
# end

# Better Approach
#
# defmodule Solution do
#   @spec is_power_of_two(n :: integer) :: boolean
#   def is_power_of_two(n) when n <= 0, do: false
#   def is_power_of_two(1), do: true
#   def is_power_of_two(n), do: rem(n, 2) == 0 and is_power_of_two(div(n, 2))
# end

defmodule Solution do
  import Bitwise

  @spec is_power_of_two(n :: integer) :: boolean
  def is_power_of_two(n) do
    n > 0 and (n &&& n - 1) == 0
  end
end
