# Brute Force
#
# defmodule Solution do
#   @spec middle_node(head :: ListNode.t | nil) :: ListNode.t | nil
#   def middle_node(head) do
#     nodes = to_nodes(head)
#     Enum.at(nodes, div(length(nodes), 2))
#   end
#
#   defp to_nodes(nil), do: []
#   defp to_nodes(node), do: [node | to_nodes(node.next)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec middle_node(head :: ListNode.t | nil) :: ListNode.t | nil
#   def middle_node(head), do: walk(head, div(count(head), 2))
#
#   defp count(nil), do: 0
#   defp count(node), do: 1 + count(node.next)
#
#   defp walk(node, 0), do: node
#   defp walk(node, steps), do: walk(node.next, steps - 1)
# end

defmodule Solution do
  @spec middle_node(head :: ListNode.t | nil) :: ListNode.t | nil
  def middle_node(head), do: walk(head, head)

  defp walk(slow, %ListNode{next: %ListNode{next: fast_next}}), do: walk(slow.next, fast_next)
  defp walk(slow, _fast), do: slow
end