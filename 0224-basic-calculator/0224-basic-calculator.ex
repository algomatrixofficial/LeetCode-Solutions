# Brute Force
#
# defmodule Solution do
#   @spec calculate(s :: String.t) :: integer
#   def calculate(s) do
#     {res, _} = parse(String.to_charlist(s), 0, 1)
#     res
#   end
#
#   def parse([], res, _sign), do: {res, []}
#   def parse([?) | rest], res, _sign), do: {res, rest}
#   def parse([?( | rest], res, sign) do
#     {v, rest2} = parse(rest, 0, 1)
#     parse(rest2, res + sign * v, 1)
#   end
#   def parse([?+ | rest], res, _sign), do: parse(rest, res, 1)
#   def parse([?- | rest], res, _sign), do: parse(rest, res, -1)
#   def parse([c | _] = chars, res, sign) when c in ?0..?9 do
#     {digits, rest} = Enum.split_while(chars, &(&1 in ?0..?9))
#     parse(rest, res + sign * List.to_integer(digits), 1)
#   end
#   def parse([_ | rest], res, sign), do: parse(rest, res, sign)
# end

# Better Approach
#
# defmodule Solution do
#   @spec calculate(s :: String.t) :: integer
#   def calculate(s), do: go(String.to_charlist(s), [1], 1, 0)
#
#   def go([], _signs, _sign, res), do: res
#   def go([?+ | rest], [top | _] = signs, _sign, res), do: go(rest, signs, top, res)
#   def go([?- | rest], [top | _] = signs, _sign, res), do: go(rest, signs, -top, res)
#   def go([?( | rest], signs, sign, res), do: go(rest, [sign | signs], sign, res)
#   def go([?) | rest], [_ | signs], sign, res), do: go(rest, signs, sign, res)
#   def go([c | _] = chars, signs, sign, res) when c in ?0..?9 do
#     {digits, rest} = Enum.split_while(chars, &(&1 in ?0..?9))
#     go(rest, signs, sign, res + sign * List.to_integer(digits))
#   end
#   def go([_ | rest], signs, sign, res), do: go(rest, signs, sign, res)
# end

defmodule Solution do
  @spec calculate(s :: String.t) :: integer
  def calculate(s) do
    {res, sign, num, _} =
      s
      |> String.to_charlist()
      |> Enum.reduce({0, 1, 0, []}, fn c, {res, sign, num, st} ->
        cond do
          c in ?0..?9 -> {res, sign, num * 10 + (c - ?0), st}
          c == ?+ -> {res + sign * num, 1, 0, st}
          c == ?- -> {res + sign * num, -1, 0, st}
          c == ?( -> {0, 1, 0, [sign, res | st]}
          c == ?) ->
            [s1, r1 | rest] = st
            {(res + sign * num) * s1 + r1, 1, 0, rest}
          true -> {res, sign, num, st}
        end
      end)
    res + sign * num
  end
end
