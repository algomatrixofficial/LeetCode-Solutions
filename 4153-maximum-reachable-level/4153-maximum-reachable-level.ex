# Brute Force
#
# defmodule Solution do
#   @spec max_level(x :: integer, fast_rate :: integer, slow_rate :: integer, t :: integer) :: integer
#   def max_level(x, fast_rate, slow_rate, t) do
#     cost = if x < 70, do: fast_rate, else: slow_rate
#     if x < 100 and t >= cost, do: max_level(x + 1, fast_rate, slow_rate, t - cost), else: x
#   end
# end

defmodule Solution do
  @spec max_level(x :: integer, fast_rate :: integer, slow_rate :: integer, t :: integer) :: integer
  def max_level(x, fast_rate, slow_rate, t) do
    {level, time} =
      if x < 70 do
        k = min(70 - x, div(t, fast_rate))
        {x + k, t - k * fast_rate}
      else
        {x, t}
      end
    if level >= 70, do: level + min(100 - level, div(time, slow_rate)), else: level
  end
end
