# Brute Force
#
# defmodule Solution do
#   @spec remove_nth_from_end(head :: ListNode.t | nil, n :: integer) :: ListNode.t | nil
#   def remove_nth_from_end(head, n) do
#     skip(head, count_nodes(head, 0) - n)
#   end
#
#   defp count_nodes(nil, count), do: count
#   defp count_nodes(node, count), do: count_nodes(node.next, count + 1)
#
#   defp skip(node, 0), do: node.next
#   defp skip(node, k), do: %ListNode{node | next: skip(node.next, k - 1)}
# end

# Better Approach
#
# defmodule Solution do
#   @spec remove_nth_from_end(head :: ListNode.t | nil, n :: integer) :: ListNode.t | nil
#   def remove_nth_from_end(head, n) do
#     collect(head, [])
#     |> List.delete_at(n - 1)
#     |> Enum.reduce(nil, fn node, acc -> %ListNode{node | next: acc} end)
#   end
#
#   defp collect(nil, nodes), do: nodes
#   defp collect(node, nodes), do: collect(node.next, [node | nodes])
# end

defmodule Solution do
  @spec remove_nth_from_end(head :: ListNode.t | nil, n :: integer) :: ListNode.t | nil
  def remove_nth_from_end(head, n) do
    walk(head, advance(head, n))
  end

  defp advance(node, 0), do: node
  defp advance(node, k), do: advance(node.next, k - 1)

  defp walk(slow, nil), do: slow.next
  defp walk(slow, fast), do: %ListNode{slow | next: walk(slow.next, fast.next)}
end