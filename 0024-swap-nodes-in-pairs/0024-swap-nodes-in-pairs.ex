# Brute Force
#
# defmodule Solution do
#   @spec swap_pairs(head :: ListNode.t | nil) :: ListNode.t | nil
#   def swap_pairs(head) do
#     head
#     |> to_list()
#     |> Enum.chunk_every(2)
#     |> Enum.flat_map(&Enum.reverse/1)
#     |> Enum.reverse()
#     |> Enum.reduce(nil, fn x, next -> %ListNode{val: x, next: next} end)
#   end
#
#   defp to_list(nil), do: []
#   defp to_list(%ListNode{val: v, next: n}), do: [v | to_list(n)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec swap_pairs(head :: ListNode.t | nil) :: ListNode.t | nil
#   def swap_pairs(nil), do: nil
#   def swap_pairs(%ListNode{next: nil} = head), do: head
#   def swap_pairs(%ListNode{val: a, next: %ListNode{val: b, next: rest}}) do
#     %ListNode{val: b, next: %ListNode{val: a, next: swap_pairs(rest)}}
#   end
# end

defmodule Solution do
  @spec swap_pairs(head :: ListNode.t | nil) :: ListNode.t | nil
  def swap_pairs(nil), do: nil
  def swap_pairs(%ListNode{next: nil} = head), do: head

  def swap_pairs(%ListNode{next: second} = first) do
    %ListNode{second | next: %ListNode{first | next: swap_pairs(second.next)}}
  end
end
