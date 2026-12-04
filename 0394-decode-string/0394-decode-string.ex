# Brute Force
#
# defmodule Solution do
#   @spec decode_string(s :: String.t) :: String.t
#   def decode_string(s) do
#     case Regex.run(~r/(\d+)\[([a-z]*)\]/, s, return: :index) do
#       nil -> s
#       [{start, len}, {ks, kl}, {is, il}] ->
#         k = s |> binary_part(ks, kl) |> String.to_integer()
#         inner = binary_part(s, is, il)
#         prefix = binary_part(s, 0, start)
#         suffix = binary_part(s, start + len, byte_size(s) - start - len)
#         decode_string(prefix <> String.duplicate(inner, k) <> suffix)
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec decode_string(s :: String.t) :: String.t
#   def decode_string(s) do
#     {res, _} = decode(String.to_charlist(s), [])
#     res |> Enum.reverse() |> List.to_string()
#   end
#
#   defp decode([], acc), do: {acc, []}
#   defp decode([?] | rest], acc), do: {acc, rest}
#   defp decode([c | _] = chars, acc) when c in ?0..?9 do
#     {digits, [?[ | rest]} = Enum.split_while(chars, &(&1 in ?0..?9))
#     k = List.to_integer(digits)
#     {inner, rest} = decode(rest, [])
#     piece = inner |> Enum.reverse() |> List.duplicate(k) |> List.flatten() |> Enum.reverse()
#     decode(rest, piece ++ acc)
#   end
#   defp decode([c | rest], acc), do: decode(rest, [c | acc])
# end

defmodule Solution do
  @spec decode_string(s :: String.t) :: String.t
  def decode_string(s) do
    {cur, _k, _stack} =
      s
      |> String.to_charlist()
      |> Enum.reduce({"", 0, []}, fn c, {cur, k, stack} ->
        cond do
          c in ?0..?9 -> {cur, k * 10 + (c - ?0), stack}
          c == ?[ -> {"", 0, [{cur, k} | stack]}
          c == ?] ->
            [{prev, times} | rest] = stack
            {prev <> String.duplicate(cur, times), 0, rest}
          true -> {cur <> <<c>>, k, stack}
        end
      end)
    cur
  end
end
