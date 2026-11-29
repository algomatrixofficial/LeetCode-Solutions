# Brute Force
#
# defmodule Solution do
#   @spec add_two_numbers(l1 :: ListNode.t | nil, l2 :: ListNode.t | nil) :: ListNode.t | nil
#   def add_two_numbers(l1, l2) do
#     a = to_list(l1)
#     b = to_list(l2)
#     n = max(length(a), length(b))
#     a = a ++ List.duplicate(0, n - length(a))
#     b = b ++ List.duplicate(0, n - length(b))
#     {digits, carry} =
#       Enum.zip(a, b)
#       |> Enum.reduce({[], 0}, fn {x, y}, {acc, c} ->
#         s = x + y + c
#         {[rem(s, 10) | acc], div(s, 10)}
#       end)
#     digits = if carry > 0, do: [carry | digits], else: digits
#     Enum.reduce(digits, nil, fn d, next -> %ListNode{val: d, next: next} end)
#   end
#
#   defp to_list(nil), do: []
#   defp to_list(%ListNode{val: v, next: n}), do: [v | to_list(n)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec add_two_numbers(l1 :: ListNode.t | nil, l2 :: ListNode.t | nil) :: ListNode.t | nil
#   def add_two_numbers(l1, l2), do: add(l1, l2, 0)
#
#   def add(nil, nil, 0), do: nil
#   def add(a, b, c) do
#     {av, an} = if a, do: {a.val, a.next}, else: {0, nil}
#     {bv, bn} = if b, do: {b.val, b.next}, else: {0, nil}
#     s = av + bv + c
#     %ListNode{val: rem(s, 10), next: add(an, bn, div(s, 10))}
#   end
# end

defmodule Solution do
  @spec add_two_numbers(l1 :: ListNode.t | nil, l2 :: ListNode.t | nil) :: ListNode.t | nil
  def add_two_numbers(l1, l2) do
    loop(l1, l2, 0, [])
    |> Enum.reduce(nil, fn d, next -> %ListNode{val: d, next: next} end)
  end

  def loop(nil, nil, 0, acc), do: acc

  def loop(a, b, c, acc) do
    {av, an} = if a, do: {a.val, a.next}, else: {0, nil}
    {bv, bn} = if b, do: {b.val, b.next}, else: {0, nil}
    s = av + bv + c
    loop(an, bn, div(s, 10), [rem(s, 10) | acc])
  end
end
