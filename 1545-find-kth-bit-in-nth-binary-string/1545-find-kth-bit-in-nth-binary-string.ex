# Brute Force
#
# defmodule Solution do
#   @spec find_kth_bit(n :: integer, k :: integer) :: char
#   def find_kth_bit(n, k) do
#     s =
#       Enum.reduce(2..n//1, ~c"0", fn _, s ->
#         inv = s |> Enum.reverse() |> Enum.map(fn c -> if c == ?0, do: ?1, else: ?0 end)
#         s ++ [?1] ++ inv
#       end)
#
#     Enum.at(s, k - 1)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec find_kth_bit(n :: integer, k :: integer) :: char
#   def find_kth_bit(1, _), do: ?0
#
#   def find_kth_bit(n, k) do
#     mid = Bitwise.bsl(1, n - 1)
#     cond do
#       k == mid -> ?1
#       k < mid -> find_kth_bit(n - 1, k)
#       find_kth_bit(n - 1, 2 * mid - k) == ?0 -> ?1
#       true -> ?0
#     end
#   end
# end

defmodule Solution do
  import Bitwise

  @spec find_kth_bit(n :: integer, k :: integer) :: char
  def find_kth_bit(_n, k) do
    if (k &&& 1) == 1 do
      ?0 + ((k >>> 1) &&& 1)
    else
      odd = div(k, k &&& -k)
      ?0 + (1 - ((odd >>> 1) &&& 1))
    end
  end
end
