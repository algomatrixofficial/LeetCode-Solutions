# Brute Force
#
# defmodule Solution do
#   @spec delete_middle(head :: ListNode.t | nil) :: ListNode.t | nil
#   def delete_middle(head) do
#     nodes = to_nodes(head)
#     mid = div(length(nodes), 2)
#
#     nodes
#     |> List.delete_at(mid)
#     |> List.foldr(nil, fn node, acc -> %ListNode{node | next: acc} end)
#   end
#
#   defp to_nodes(nil), do: []
#   defp to_nodes(node), do: [node | to_nodes(node.next)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec delete_middle(head :: ListNode.t | nil) :: ListNode.t | nil
#   def delete_middle(%ListNode{next: nil}), do: nil
#   def delete_middle(head), do: skip(head, div(count(head), 2) - 1)
#
#   defp count(nil), do: 0
#   defp count(node), do: 1 + count(node.next)
#
#   defp skip(node, 0), do: %ListNode{node | next: node.next.next}
#   defp skip(node, k), do: %ListNode{node | next: skip(node.next, k - 1)}
# end

defmodule Solution do
  @spec delete_middle(head :: ListNode.t | nil) :: ListNode.t | nil
  def delete_middle(%ListNode{next: nil}), do: nil
  def delete_middle(head), do: walk(head, head.next.next)

  defp walk(slow, %ListNode{next: %ListNode{next: fast_next}}),
    do: %ListNode{slow | next: walk(slow.next, fast_next)}

  defp walk(slow, _fast), do: %ListNode{slow | next: slow.next.next}
end