# Brute Force
#
# defmodule Solution do
#   @spec odd_even_list(head :: ListNode.t | nil) :: ListNode.t | nil
#   def odd_even_list(head) do
#     indexed = head |> to_values() |> Enum.with_index(1)
#     odds = for {val, i} <- indexed, rem(i, 2) == 1, do: val
#     evens = for {val, i} <- indexed, rem(i, 2) == 0, do: val
#     List.foldr(odds ++ evens, nil, fn val, acc -> %ListNode{val: val, next: acc} end)
#   end
#
#   defp to_values(nil), do: []
#   defp to_values(node), do: [node.val | to_values(node.next)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec odd_even_list(head :: ListNode.t | nil) :: ListNode.t | nil
#   def odd_even_list(head) do
#     indexed = head |> to_nodes() |> Enum.with_index(1)
#     odds = for {node, i} <- indexed, rem(i, 2) == 1, do: node
#     evens = for {node, i} <- indexed, rem(i, 2) == 0, do: node
#     List.foldr(odds ++ evens, nil, fn node, acc -> %ListNode{node | next: acc} end)
#   end
#
#   defp to_nodes(nil), do: []
#   defp to_nodes(node), do: [node | to_nodes(node.next)]
# end

defmodule Solution do
  @spec odd_even_list(head :: ListNode.t | nil) :: ListNode.t | nil
  def odd_even_list(head) do
    {odd, even} = unzip(head)
    append(odd, even)
  end

  defp unzip(nil), do: {nil, nil}

  defp unzip(node) do
    {next_chain, after_chain} = unzip(node.next)
    {%ListNode{node | next: after_chain}, next_chain}
  end

  defp append(nil, even), do: even
  defp append(node, even), do: %ListNode{node | next: append(node.next, even)}
end