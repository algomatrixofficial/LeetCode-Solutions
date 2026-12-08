# Brute Force
#
# defmodule Solution do
#   @spec merge_k_lists(lists :: [ListNode.t | nil]) :: ListNode.t | nil
#   def merge_k_lists(lists) do
#     lists
#     |> Enum.flat_map(&to_values/1)
#     |> Enum.sort()
#     |> List.foldr(nil, fn val, acc -> %ListNode{val: val, next: acc} end)
#   end
#
#   defp to_values(nil), do: []
#   defp to_values(node), do: [node.val | to_values(node.next)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec merge_k_lists(lists :: [ListNode.t | nil]) :: ListNode.t | nil
#   def merge_k_lists(lists) do
#     Enum.reduce(lists, nil, fn head, result -> merge_two(result, head) end)
#   end
#
#   defp merge_two(nil, second), do: second
#   defp merge_two(first, nil), do: first
#   defp merge_two(first, second) do
#     if first.val <= second.val do
#       %ListNode{first | next: merge_two(first.next, second)}
#     else
#       %ListNode{second | next: merge_two(first, second.next)}
#     end
#   end
# end

defmodule Solution do
  @spec merge_k_lists(lists :: [ListNode.t | nil]) :: ListNode.t | nil
  def merge_k_lists(lists) do
    heap =
      lists
      |> Enum.with_index()
      |> Enum.reduce(:gb_sets.new(), fn
        {nil, _}, set -> set
        {head, i}, set -> :gb_sets.add({head.val, i, head}, set)
      end)

    drain(heap, [])
  end

  defp drain(heap, values) do
    if :gb_sets.is_empty(heap) do
      Enum.reduce(values, nil, fn val, acc -> %ListNode{val: val, next: acc} end)
    else
      {{val, i, smallest}, rest} = :gb_sets.take_smallest(heap)

      rest =
        if smallest.next,
          do: :gb_sets.add({smallest.next.val, i, smallest.next}, rest),
          else: rest

      drain(rest, [val | values])
    end
  end
end