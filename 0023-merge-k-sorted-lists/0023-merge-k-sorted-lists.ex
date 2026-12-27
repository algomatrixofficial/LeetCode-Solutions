# Brute Force
#
# defmodule Solution do
#   @spec merge_k_lists(lists :: [ListNode.t | nil]) :: ListNode.t | nil
#   def merge_k_lists(lists) do
#     lists
#     |> Enum.flat_map(&values(&1, []))
#     |> Enum.sort()
#     |> List.foldr(nil, fn val, next -> %ListNode{val: val, next: next} end)
#   end
#
#   defp values(nil, acc), do: Enum.reverse(acc)
#   defp values(node, acc), do: values(node.next, [node.val | acc])
# end

# Better Approach
#
# defmodule Solution do
#   @spec merge_k_lists(lists :: [ListNode.t | nil]) :: ListNode.t | nil
#   def merge_k_lists(lists), do: Enum.reduce(lists, nil, fn head, result -> merge_two(result, head) end)
#
#   defp merge_two(nil, second), do: second
#   defp merge_two(first, nil), do: first
#   defp merge_two(first, second) do
#     if first.val <= second.val,
#       do: %ListNode{first | next: merge_two(first.next, second)},
#       else: %ListNode{second | next: merge_two(first, second.next)}
#   end
# end

defmodule Solution do
  @spec merge_k_lists(lists :: [ListNode.t | nil]) :: ListNode.t | nil
  def merge_k_lists(lists) do
    {heap, id} =
      Enum.reduce(lists, {:gb_sets.new(), 0}, fn
        nil, acc -> acc
        head, {heap, id} -> {:gb_sets.add({head.val, id, head}, heap), id + 1}
      end)
    heap |> drain(id, []) |> List.foldr(nil, fn val, next -> %ListNode{val: val, next: next} end)
  end

  defp drain(heap, id, acc) do
    if :gb_sets.is_empty(heap) do
      Enum.reverse(acc)
    else
      {{val, _, smallest}, heap} = :gb_sets.take_smallest(heap)
      case smallest.next do
        nil -> drain(heap, id, [val | acc])
        next -> drain(:gb_sets.add({next.val, id, next}, heap), id + 1, [val | acc])
      end
    end
  end
end
