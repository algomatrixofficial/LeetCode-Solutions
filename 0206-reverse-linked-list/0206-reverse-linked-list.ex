# Brute Force
#
# defmodule Solution do
#   @spec reverse_list(head :: ListNode.t | nil) :: ListNode.t | nil
#   def reverse_list(head) do
#     head |> to_list() |> Enum.reduce(nil, fn x, next -> %ListNode{val: x, next: next} end)
#   end
#
#   defp to_list(nil), do: []
#   defp to_list(%ListNode{val: v, next: n}), do: [v | to_list(n)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec reverse_list(head :: ListNode.t | nil) :: ListNode.t | nil
#   def reverse_list(head), do: go(head, nil)
#
#   defp go(nil, prev), do: prev
#   defp go(%ListNode{next: n} = node, prev), do: go(n, %ListNode{node | next: prev})
# end

defmodule Solution do
  @spec reverse_list(head :: ListNode.t | nil) :: ListNode.t | nil
  def reverse_list(head), do: loop(head, nil)

  def loop(nil, prev), do: prev
  def loop(%ListNode{val: v, next: n}, prev), do: loop(n, %ListNode{val: v, next: prev})
end
