# Brute Force
#
# defmodule Solution do
#   @spec merge_two_lists(list1 :: ListNode.t | nil, list2 :: ListNode.t | nil) :: ListNode.t | nil
#   def merge_two_lists(list1, list2) do
#     (to_list(list1) ++ to_list(list2))
#     |> Enum.sort(:desc)
#     |> Enum.reduce(nil, fn x, next -> %ListNode{val: x, next: next} end)
#   end
#
#   defp to_list(nil), do: []
#   defp to_list(%ListNode{val: v, next: n}), do: [v | to_list(n)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec merge_two_lists(list1 :: ListNode.t | nil, list2 :: ListNode.t | nil) :: ListNode.t | nil
#   def merge_two_lists(nil, b), do: b
#   def merge_two_lists(a, nil), do: a
#   def merge_two_lists(a, b) do
#     if a.val <= b.val,
#       do: %ListNode{a | next: merge_two_lists(a.next, b)},
#       else: %ListNode{b | next: merge_two_lists(a, b.next)}
#   end
# end

defmodule Solution do
  @spec merge_two_lists(list1 :: ListNode.t | nil, list2 :: ListNode.t | nil) :: ListNode.t | nil
  def merge_two_lists(list1, list2) do
    merge(list1, list2, [])
    |> Enum.reduce(nil, fn x, next -> %ListNode{val: x, next: next} end)
  end

  def merge(nil, nil, acc), do: acc
  def merge(nil, b, acc), do: merge(b.next, nil, [b.val | acc])
  def merge(a, nil, acc), do: merge(a.next, nil, [a.val | acc])

  def merge(a, b, acc) do
    if a.val <= b.val,
      do: merge(a.next, b, [a.val | acc]),
      else: merge(a, b.next, [b.val | acc])
  end
end
