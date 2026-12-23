# Brute Force
#
# defmodule Solution do
#   @spec calculate_score(word :: String.t, chars :: String.t, limits :: [integer]) :: integer
#   def calculate_score(word, chars, limits) do
#     w = String.to_charlist(word)
#     chars
#     |> String.to_charlist()
#     |> Enum.zip(limits)
#     |> Enum.map(fn {ch, lim} ->
#       {_, got} =
#         Enum.reduce(w, {0, 0}, fn c, {used, got} ->
#           if c == ch and used < lim, do: {used + 1, got + 1}, else: {used, got}
#         end)
#       got
#     end)
#     |> Enum.sum()
#   end
# end

defmodule Solution do
  @spec calculate_score(word :: String.t, chars :: String.t, limits :: [integer]) :: integer
  def calculate_score(word, chars, limits) do
    cnt = word |> String.to_charlist() |> Enum.frequencies()
    chars
    |> String.to_charlist()
    |> Enum.zip(limits)
    |> Enum.map(fn {ch, lim} -> min(Map.get(cnt, ch, 0), lim) end)
    |> Enum.sum()
  end
end
