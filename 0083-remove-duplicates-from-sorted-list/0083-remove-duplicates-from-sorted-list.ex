# Brute Force
#
# defmodule Solution do
#   @spec delete_duplicates(head :: ListNode.t | nil) :: ListNode.t | nil
#   def delete_duplicates(head) do
#     head
#     |> to_values()
#     |> Enum.dedup()
#     |> List.foldr(nil, fn val, acc -> %ListNode{val: val, next: acc} end)
#   end
#
#   defp to_values(nil), do: []
#   defp to_values(node), do: [node.val | to_values(node.next)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec delete_duplicates(head :: ListNode.t | nil) :: ListNode.t | nil
#   def delete_duplicates(nil), do: nil
#   def delete_duplicates(%ListNode{next: nil} = head), do: head
#
#   def delete_duplicates(head) do
#     rest = delete_duplicates(head.next)
#
#     if head.val == rest.val,
#       do: %ListNode{head | next: rest.next},
#       else: %ListNode{head | next: rest}
#   end
# end

defmodule Solution do
  @spec delete_duplicates(head :: ListNode.t | nil) :: ListNode.t | nil
  def delete_duplicates(nil), do: nil
  def delete_duplicates(%ListNode{next: nil} = curr), do: curr

  def delete_duplicates(%ListNode{val: v, next: %ListNode{val: v} = next} = curr),
    do: delete_duplicates(%ListNode{curr | next: next.next})

  def delete_duplicates(curr), do: %ListNode{curr | next: delete_duplicates(curr.next)}
end