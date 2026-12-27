# Brute Force
#
# defmodule Solution do
#   @spec is_valid(s :: String.t) :: boolean
#   def is_valid(s), do: reduce(String.to_charlist(s))
#
#   defp reduce(chars) do
#     case remove_pair(chars, []) do
#       {:found, rest} -> reduce(rest)
#       :none -> chars == []
#     end
#   end
#
#   defp remove_pair([a, b | rest], acc) when [a, b] in [~c"()", ~c"[]", ~c"{}"], do: {:found, Enum.reverse(acc, rest)}
#   defp remove_pair([a | rest], acc), do: remove_pair(rest, [a | acc])
#   defp remove_pair([], _acc), do: :none
# end

# Better Approach
#
# defmodule Solution do
#   @spec is_valid(s :: String.t) :: boolean
#   def is_valid(s), do: check(String.to_charlist(s), [])
#
#   defp check([], stack), do: stack == []
#   defp check([val | rest], stack) when val in ~c"([{", do: check(rest, [val | stack])
#   defp check([_ | _], []), do: false
#   defp check([val | rest], [open | stack]) do
#     if [open, val] in [~c"()", ~c"[]", ~c"{}"], do: check(rest, stack), else: false
#   end
# end

defmodule Solution do
  @spec is_valid(s :: String.t) :: boolean
  def is_valid(s) do
    if rem(String.length(s), 2) == 1, do: false, else: check(String.to_charlist(s), [])
  end

  defp check([], stack), do: stack == []
  defp check([?( | rest], stack), do: check(rest, [?) | stack])
  defp check([?[ | rest], stack), do: check(rest, [?] | stack])
  defp check([?{ | rest], stack), do: check(rest, [?} | stack])
  defp check([val | rest], [val | stack]), do: check(rest, stack)
  defp check(_, _), do: false
end
