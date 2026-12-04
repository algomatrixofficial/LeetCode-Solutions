# Brute Force
#
# defmodule Solution do
#   @spec last_remaining(n :: integer) :: integer
#   def last_remaining(n), do: go(Enum.to_list(1..n), true)
#
#   defp go([x], _left), do: x
#   defp go(v, left) do
#     start = if left or rem(length(v), 2) == 1, do: 1, else: 0
#     v |> Enum.drop(start) |> Enum.take_every(2) |> go(not left)
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec last_remaining(n :: integer) :: integer
#   def last_remaining(1), do: 1
#   def last_remaining(n), do: 2 * (div(n, 2) + 1 - last_remaining(div(n, 2)))
# end

defmodule Solution do
  @spec last_remaining(n :: integer) :: integer
  def last_remaining(n), do: loop(1, 1, n, true)

  def loop(head, _step, 1, _left), do: head

  def loop(head, step, remaining, left) do
    head = if left or rem(remaining, 2) == 1, do: head + step, else: head
    loop(head, step * 2, div(remaining, 2), not left)
  end
end
