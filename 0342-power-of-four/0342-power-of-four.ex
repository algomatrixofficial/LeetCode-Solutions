# Brute Force
#
# defmodule Solution do
#   @spec is_power_of_four(n :: integer) :: boolean
#   def is_power_of_four(n) when n <= 0, do: false
#   def is_power_of_four(n), do: strip(n) == 1
#
#   defp strip(n) when rem(n, 4) == 0, do: strip(div(n, 4))
#   defp strip(n), do: n
# end

# Better Approach
#
# defmodule Solution do
#   @spec is_power_of_four(n :: integer) :: boolean
#   def is_power_of_four(n) when n <= 0, do: false
#   def is_power_of_four(1), do: true
#   def is_power_of_four(n), do: rem(n, 4) == 0 and is_power_of_four(div(n, 4))
# end

defmodule Solution do
  import Bitwise

  @spec is_power_of_four(n :: integer) :: boolean
  def is_power_of_four(n), do: n > 0 and (n &&& n - 1) == 0 and (n &&& 0x55555555) != 0
end
