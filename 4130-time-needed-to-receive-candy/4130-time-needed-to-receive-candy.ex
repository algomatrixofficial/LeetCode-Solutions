# Brute Force
#
# defmodule Solution do
#   @spec candy_distribution(num_adults :: integer, num_children :: integer) :: integer
#   def candy_distribution(num_adults, num_children) do
#     adults = List.duplicate(0, num_adults)
#     children = List.duplicate(0, num_children) ++ [1]
#     serve(adults, children, 0)
#   end
#
#   def serve(adults, children, t) do
#     for_kids = 8
#     for_adults = if length(children) < for_kids, do: 4 + for_kids - length(children), else: 4
#     for_kids = if length(adults) < for_adults, do: for_kids + for_adults - length(adults), else: for_kids
#     {served, rest} = Enum.split(children, for_kids)
#     if 1 in served do
#       t
#     else
#       serve(Enum.drop(adults, for_adults), rest, t + 5)
#     end
#   end
# end

# Better Approach
#
# defmodule Solution do
#   @spec candy_distribution(num_adults :: integer, num_children :: integer) :: integer
#   def candy_distribution(num_adults, num_children) do
#     step(num_adults, num_children + 1, 0)
#   end
#
#   def step(adults, kids, t) do
#     kids_get = min(kids, 8 + max(0, 4 - adults))
#     adults_get = min(adults, 4 + max(0, 8 - kids))
#     if kids_get >= kids, do: t, else: step(adults - adults_get, kids - kids_get, t + 5)
#   end
# end

defmodule Solution do
  @spec candy_distribution(num_adults :: integer, num_children :: integer) :: integer
  def candy_distribution(num_adults, num_children) do
    kids = num_children + 1
    bags = min(div(kids + 7, 8), div(kids + num_adults + 11, 12))
    5 * (bags - 1)
  end
end
