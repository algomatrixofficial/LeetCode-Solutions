# Brute Force
#
# defmodule Solution do
#   @spec remove_nth_from_end(head :: ListNode.t | nil, n :: integer) :: ListNode.t | nil
#   def remove_nth_from_end(head, n) do
#     count = count_nodes(head, 0)
#     if count == n, do: head.next, else: unlink(head, count - n)
#   end
#
#   defp count_nodes(nil, count), do: count
#   defp count_nodes(node, count), do: count_nodes(node.next, count + 1)
#
#   defp unlink(node, 0), do: node.next
#   defp unlink(node, k), do: %ListNode{node | next: unlink(node.next, k - 1)}
# end

# Better Approach
#
# defmodule Solution do
#   @spec remove_nth_from_end(head :: ListNode.t | nil, n :: integer) :: ListNode.t | nil
#   def remove_nth_from_end(head, n) do
#     nodes = to_list(head, [])
#     index = length(nodes) - n
#     if index == 0 do
#       head.next
#     else
#       nodes
#       |> List.delete_at(index)
#       |> List.foldr(nil, fn node, next -> %ListNode{node | next: next} end)
#     end
#   end
#
#   defp to_list(nil, acc), do: Enum.reverse(acc)
#   defp to_list(node, acc), do: to_list(node.next, [node | acc])
# end

defmodule Solution do
  @spec remove_nth_from_end(head :: ListNode.t | nil, n :: integer) :: ListNode.t | nil
  def remove_nth_from_end(head, n) do
    {result, _} = walk(head, n)
    result
  end

  defp walk(nil, _n), do: {nil, 0}
  defp walk(node, n) do
    {rest, from_end} = walk(node.next, n)
    if from_end + 1 == n,
      do: {rest, from_end + 1},
      else: {%ListNode{node | next: rest}, from_end + 1}
  end
end
