# Brute Force
#
# defmodule Solution do
#   @spec rotate_right(head :: ListNode.t | nil, k :: integer) :: ListNode.t | nil
#   def rotate_right(nil, _k), do: nil
#   def rotate_right(%ListNode{next: nil} = head, _k), do: head
#   def rotate_right(head, 0), do: head
#   def rotate_right(head, k), do: rotate_right(move_last_to_front(head), k - 1)
#
#   defp move_last_to_front(head) do
#     {last, rest} = take_last(head)
#     %ListNode{last | next: rest}
#   end
#
#   defp take_last(%ListNode{next: nil} = node), do: {node, nil}
#   defp take_last(node) do
#     {last, rest} = take_last(node.next)
#     {last, %ListNode{node | next: rest}}
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec rotate_right(head :: ListNode.t | nil, k :: integer) :: ListNode.t | nil
#   def rotate_right(nil, _k), do: nil
#   def rotate_right(%ListNode{next: nil} = head, _k), do: head
#   def rotate_right(head, k), do: moves(head, rem(k, count(head)))
#
#   defp moves(head, 0), do: head
#   defp moves(head, k) do
#     {last, rest} = take_last(head)
#     moves(%ListNode{last | next: rest}, k - 1)
#   end
#
#   defp count(nil), do: 0
#   defp count(node), do: 1 + count(node.next)
#
#   defp take_last(%ListNode{next: nil} = node), do: {node, nil}
#   defp take_last(node) do
#     {last, rest} = take_last(node.next)
#     {last, %ListNode{node | next: rest}}
#   end
# end

defmodule Solution do
  @spec rotate_right(head :: ListNode.t | nil, k :: integer) :: ListNode.t | nil
  def rotate_right(nil, _k), do: nil

  def rotate_right(head, k) do
    values = to_values(head)
    len = length(values)
    {front, back} = Enum.split(values, len - rem(k, len))
    List.foldr(back ++ front, nil, fn val, acc -> %ListNode{val: val, next: acc} end)
  end

  defp to_values(nil), do: []
  defp to_values(node), do: [node.val | to_values(node.next)]
end