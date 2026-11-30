# Brute Force
#
# defmodule Solution do
#   @spec remove_elements(head :: ListNode.t | nil, val :: integer) :: ListNode.t | nil
#   def remove_elements(head, val) do
#     head
#     |> to_list()
#     |> Enum.reject(&(&1 == val))
#     |> List.foldr(nil, fn x, next -> %ListNode{val: x, next: next} end)
#   end
#
#   defp to_list(nil), do: []
#   defp to_list(%ListNode{val: v, next: n}), do: [v | to_list(n)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec remove_elements(head :: ListNode.t | nil, val :: integer) :: ListNode.t | nil
#   def remove_elements(nil, _val), do: nil
#   def remove_elements(%ListNode{val: v, next: n}, val) when v == val, do: remove_elements(n, val)
#   def remove_elements(%ListNode{} = node, val), do: %ListNode{node | next: remove_elements(node.next, val)}
# end

defmodule Solution do
  @spec remove_elements(head :: ListNode.t | nil, val :: integer) :: ListNode.t | nil
  def remove_elements(head, val) do
    head
    |> keep(val, [])
    |> Enum.reduce(nil, fn x, next -> %ListNode{val: x, next: next} end)
  end

  def keep(nil, _val, acc), do: acc
  def keep(%ListNode{val: v, next: n}, val, acc) when v == val, do: keep(n, val, acc)
  def keep(%ListNode{val: v, next: n}, val, acc), do: keep(n, val, [v | acc])
end
