# Brute Force
#
# defmodule Solution do
#   @spec reverse_k_group(head :: ListNode.t | nil, k :: integer) :: ListNode.t | nil
#   def reverse_k_group(head, k) do
#     head
#     |> to_list()
#     |> Enum.chunk_every(k)
#     |> Enum.flat_map(fn c -> if length(c) == k, do: Enum.reverse(c), else: c end)
#     |> List.foldr(nil, fn x, next -> %ListNode{val: x, next: next} end)
#   end
#
#   defp to_list(nil), do: []
#   defp to_list(%ListNode{val: v, next: n}), do: [v | to_list(n)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec reverse_k_group(head :: ListNode.t | nil, k :: integer) :: ListNode.t | nil
#   def reverse_k_group(head, k) do
#     vals = to_list(head, [])
#     full = div(length(vals), k) * k
#     {a, b} = Enum.split(vals, full)
#     out = (a |> Enum.chunk_every(k) |> Enum.flat_map(&Enum.reverse/1)) ++ b
#     List.foldr(out, nil, fn x, next -> %ListNode{val: x, next: next} end)
#   end
#
#   def to_list(nil, acc), do: Enum.reverse(acc)
#   def to_list(%ListNode{val: v, next: n}, acc), do: to_list(n, [v | acc])
# end

defmodule Solution do
  @spec reverse_k_group(head :: ListNode.t | nil, k :: integer) :: ListNode.t | nil
  def reverse_k_group(head, k) do
    case take(head, k, []) do
      {:ok, rev_nodes, rest} ->
        List.foldr(rev_nodes, reverse_k_group(rest, k), fn node, acc -> %ListNode{node | next: acc} end)

      :short ->
        head
    end
  end

  def take(node, 0, acc), do: {:ok, acc, node}
  def take(nil, _k, _acc), do: :short
  def take(%ListNode{next: n} = node, k, acc), do: take(n, k - 1, [node | acc])
end
