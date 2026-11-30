# Brute Force
#
# defmodule Solution do
#   @units [{1000000000, "Billion"}, {1000000, "Million"}, {1000, "Thousand"}, {100, "Hundred"}, {90, "Ninety"}, {80, "Eighty"}, {70, "Seventy"}, {60, "Sixty"}, {50, "Fifty"}, {40, "Forty"}, {30, "Thirty"}, {20, "Twenty"}, {19, "Nineteen"}, {18, "Eighteen"}, {17, "Seventeen"}, {16, "Sixteen"}, {15, "Fifteen"}, {14, "Fourteen"}, {13, "Thirteen"}, {12, "Twelve"}, {11, "Eleven"}, {10, "Ten"}, {9, "Nine"}, {8, "Eight"}, {7, "Seven"}, {6, "Six"}, {5, "Five"}, {4, "Four"}, {3, "Three"}, {2, "Two"}, {1, "One"}]
#
#   @spec number_to_words(num :: integer) :: String.t
#   def number_to_words(0), do: "Zero"
#   def number_to_words(num), do: go(num)
#
#   defp go(n) do
#     {v, w} = Enum.find(@units, fn {v, _} -> n >= v end)
#     head = if v >= 100, do: go(div(n, v)) <> " ", else: ""
#     tail = if rem(n, v) != 0, do: " " <> go(rem(n, v)), else: ""
#     head <> w <> tail
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @below20 {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"}
#   @tens {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"}
#
#   @spec number_to_words(num :: integer) :: String.t
#   def number_to_words(0), do: "Zero"
#   def number_to_words(num), do: helper(num)
#
#   defp helper(0), do: ""
#   defp helper(n) when n < 20, do: elem(@below20, n)
#   defp helper(n) when n < 100, do: join(elem(@tens, div(n, 10)), helper(rem(n, 10)))
#   defp helper(n) when n < 1000, do: join(elem(@below20, div(n, 100)) <> " Hundred", helper(rem(n, 100)))
#   defp helper(n) when n < 1000000, do: join(helper(div(n, 1000)) <> " Thousand", helper(rem(n, 1000)))
#   defp helper(n) when n < 1000000000, do: join(helper(div(n, 1000000)) <> " Million", helper(rem(n, 1000000)))
#   defp helper(n), do: join(helper(div(n, 1000000000)) <> " Billion", helper(rem(n, 1000000000)))
#
#   defp join(a, ""), do: a
#   defp join(a, b), do: a <> " " <> b
# end

defmodule Solution do
  @below20 {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"}
  @tens {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"}
  @scales {"", "Thousand", "Million", "Billion"}

  @spec number_to_words(num :: integer) :: String.t
  def number_to_words(0), do: "Zero"
  def number_to_words(num), do: build(num, 0, [])

  def build(0, _idx, parts), do: Enum.join(parts, " ")

  def build(n, idx, parts) do
    chunk = rem(n, 1000)
    parts = if chunk == 0, do: parts, else: [chunk_words(chunk, idx) | parts]
    build(div(n, 1000), idx + 1, parts)
  end

  def chunk_words(chunk, idx) do
    r = rem(chunk, 100)
    hundred = if chunk >= 100, do: [elem(@below20, div(chunk, 100)), "Hundred"], else: []
    rest =
      cond do
        r >= 20 and rem(r, 10) != 0 -> [elem(@tens, div(r, 10)), elem(@below20, rem(r, 10))]
        r >= 20 -> [elem(@tens, div(r, 10))]
        r > 0 -> [elem(@below20, r)]
        true -> []
      end
    scale = if idx > 0, do: [elem(@scales, idx)], else: []
    Enum.join(hundred ++ rest ++ scale, " ")
  end
end
