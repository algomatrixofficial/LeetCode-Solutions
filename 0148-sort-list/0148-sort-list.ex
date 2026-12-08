# Brute Force
#
# defmodule Solution do
#   @spec sort_list(head :: ListNode.t | nil) :: ListNode.t | nil
#   def sort_list(head) do
#     head
#     |> to_values()
#     |> Enum.reduce([], &insert/2)
#     |> List.foldr(nil, fn val, acc -> %ListNode{val: val, next: acc} end)
#   end
#
#   defp insert(val, []), do: [val]
#   defp insert(val, [first | rest]) when first < val, do: [first | insert(val, rest)]
#   defp insert(val, sorted), do: [val | sorted]
#
#   defp to_values(nil), do: []
#   defp to_values(node), do: [node.val | to_values(node.next)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec sort_list(head :: ListNode.t | nil) :: ListNode.t | nil
#   def sort_list(head) do
#     head
#     |> to_values()
#     |> Enum.sort()
#     |> List.foldr(nil, fn val, acc -> %ListNode{val: val, next: acc} end)
#   end
#
#   defp to_values(nil), do: []
#   defp to_values(node), do: [node.val | to_values(node.next)]
# end

defmodule Solution do
  @spec sort_list(head :: ListNode.t | nil) :: ListNode.t | nil
  def sort_list(nil), do: nil
  def sort_list(%ListNode{next: nil} = head), do: head

  def sort_list(head) do
    {left, right} = split(head, div(count(head), 2))
    merge(sort_list(left), sort_list(right))
  end

  defp count(nil), do: 0
  defp count(node), do: 1 + count(node.next)

  defp split(node, 0), do: {nil, node}

  defp split(node, k) do
    {left, right} = split(node.next, k - 1)
    {%ListNode{node | next: left}, right}
  end

  defp merge(nil, right), do: right
  defp merge(left, nil), do: left

  defp merge(left, right) do
    if left.val <= right.val,
      do: %ListNode{left | next: merge(left.next, right)},
      else: %ListNode{right | next: merge(left, right.next)}
  end
end