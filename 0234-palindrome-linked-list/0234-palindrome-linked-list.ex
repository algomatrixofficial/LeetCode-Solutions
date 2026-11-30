# Brute Force
#
# defmodule Solution do
#   @spec is_palindrome(head :: ListNode.t | nil) :: boolean
#   def is_palindrome(head) do
#     v = to_list(head)
#     v == Enum.reverse(v)
#   end
#
#   defp to_list(nil), do: []
#   defp to_list(%ListNode{val: v, next: n}), do: [v | to_list(n)]
# end

# Better Approach
#
# defmodule Solution do
#   @spec is_palindrome(head :: ListNode.t | nil) :: boolean
#   def is_palindrome(head) do
#     v = head |> to_list() |> List.to_tuple()
#     n = tuple_size(v)
#     Enum.all?(0..div(n, 2)//1, fn i -> i >= n - 1 - i or elem(v, i) == elem(v, n - 1 - i) end)
#   end
#
#   defp to_list(nil), do: []
#   defp to_list(%ListNode{val: v, next: n}), do: [v | to_list(n)]
# end

defmodule Solution do
  @spec is_palindrome(head :: ListNode.t | nil) :: boolean
  def is_palindrome(head) do
    {fwd, rev} = walk(head, [], [])
    fwd == rev
  end

  def walk(nil, fwd, rev), do: {Enum.reverse(fwd), rev}
  def walk(%ListNode{val: v, next: n}, fwd, rev), do: walk(n, [v | fwd], [v | rev])
end
