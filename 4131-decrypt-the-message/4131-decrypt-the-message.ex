# Brute Force
#
# defmodule Solution do
#   @spec decrypt_message(s :: String.t) :: String.t
#   def decrypt_message(s) do
#     s
#     |> String.split(" ")
#     |> Enum.map(fn token ->
#       [letters, key] = String.split(token, "#")
#       k = rem(String.to_integer(key), 26)
#       letters
#       |> String.to_charlist()
#       |> Enum.map(fn c -> Enum.reduce(1..k//1, c, fn _, x -> if x == ?a, do: ?z, else: x - 1 end) end)
#       |> List.to_string()
#     end)
#     |> Enum.join(" ")
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec decrypt_message(s :: String.t) :: String.t
#   def decrypt_message(s) do
#     s
#     |> String.split(" ")
#     |> Enum.map(fn token ->
#       [letters, key] = String.split(token, "#")
#       shift = rem(String.to_integer(key), 26)
#       for <<c <- letters>>, into: "", do: <<?a + rem(c - ?a - shift + 26, 26)>>
#     end)
#     |> Enum.join(" ")
#   end
# end

defmodule Solution do
  @spec decrypt_message(s :: String.t) :: String.t
  def decrypt_message(s) do
    s |> scan([], []) |> IO.iodata_to_binary()
  end

  def scan(<<"#", rest::binary>>, letters, acc) do
    {shift, rest2} = read_key(rest, 0)
    word = letters |> Enum.reverse() |> Enum.map(fn c -> ?a + rem(c - ?a - shift + 26, 26) end)
    acc2 = if acc == [], do: [word], else: [word, " " | acc]
    case rest2 do
      <<" ", tail::binary>> -> scan(tail, [], acc2)
      _ -> Enum.reverse(acc2)
    end
  end

  def scan(<<c, rest::binary>>, letters, acc), do: scan(rest, [c | letters], acc)

  def read_key(<<d, rest::binary>>, k) when d in ?0..?9, do: read_key(rest, rem(k * 10 + d - ?0, 26))
  def read_key(rest, k), do: {k, rest}
end
