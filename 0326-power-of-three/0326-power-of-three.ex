# Brute Force
#
# defmodule Solution do
#   @spec is_power_of_three(n :: integer) :: boolean
#   def is_power_of_three(n) when n <= 0, do: false
#   def is_power_of_three(n), do: strip(n) == 1
#
#   defp strip(n) when rem(n, 3) == 0, do: strip(div(n, 3))
#   defp strip(n), do: n
# end

# Better Approach
#
# defmodule Solution do
#   @spec is_power_of_three(n :: integer) :: boolean
#   def is_power_of_three(n) when n <= 0, do: false
#   def is_power_of_three(1), do: true
#   def is_power_of_three(n), do: rem(n, 3) == 0 and is_power_of_three(div(n, 3))
# end

defmodule Solution do
  @spec is_power_of_three(n :: integer) :: boolean
  def is_power_of_three(n), do: n > 0 and rem(1162261467, n) == 0
end
