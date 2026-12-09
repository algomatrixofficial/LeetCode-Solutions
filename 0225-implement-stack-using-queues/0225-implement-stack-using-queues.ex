# Brute Force
#
# defmodule MyStack do
#   @spec init_() :: any
#   def init_() do
#     Process.put(:qs, {:queue.new(), :queue.new()})
#   end
#
#   @spec push(x :: integer) :: any
#   def push(x) do
#     {q1, q2} = Process.get(:qs)
#     Process.put(:qs, {:queue.in(x, q1), q2})
#   end
#
#   @spec pop() :: integer
#   def pop() do
#     {q1, q2} = Process.get(:qs)
#     {last, q2} = move_all_but_last(q1, q2)
#     Process.put(:qs, {q2, :queue.new()})
#     last
#   end
#
#   @spec top() :: integer
#   def top() do
#     {q1, q2} = Process.get(:qs)
#     {last, q2} = move_all_but_last(q1, q2)
#     Process.put(:qs, {:queue.in(last, q2), :queue.new()})
#     last
#   end
#
#   @spec empty() :: boolean
#   def empty() do
#     {q1, _q2} = Process.get(:qs)
#     :queue.is_empty(q1)
#   end
#
#   defp move_all_but_last(q1, q2) do
#     {{:value, front}, rest} = :queue.out(q1)
#
#     if :queue.is_empty(rest) do
#       {front, q2}
#     else
#       move_all_but_last(rest, :queue.in(front, q2))
#     end
#   end
# end

# Better Approach
#
# defmodule MyStack do
#   @spec init_() :: any
#   def init_() do
#     Process.put(:qs, {:queue.new(), :queue.new()})
#   end
#
#   @spec push(x :: integer) :: any
#   def push(x) do
#     {q1, q2} = Process.get(:qs)
#     q2 = move_all(q1, :queue.in(x, q2))
#     Process.put(:qs, {q2, :queue.new()})
#   end
#
#   @spec pop() :: integer
#   def pop() do
#     {q1, q2} = Process.get(:qs)
#     {{:value, front}, rest} = :queue.out(q1)
#     Process.put(:qs, {rest, q2})
#     front
#   end
#
#   @spec top() :: integer
#   def top() do
#     {q1, _q2} = Process.get(:qs)
#     {:value, front} = :queue.peek(q1)
#     front
#   end
#
#   @spec empty() :: boolean
#   def empty() do
#     {q1, _q2} = Process.get(:qs)
#     :queue.is_empty(q1)
#   end
#
#   defp move_all(from, to) do
#     case :queue.out(from) do
#       {{:value, front}, rest} -> move_all(rest, :queue.in(front, to))
#       {:empty, _} -> to
#     end
#   end
# end

defmodule MyStack do
  @spec init_() :: any
  def init_() do
    Process.put(:q, :queue.new())
  end

  @spec push(x :: integer) :: any
  def push(x) do
    q = :queue.in(x, Process.get(:q))
    Process.put(:q, rotate(q, :queue.len(q) - 1))
  end

  @spec pop() :: integer
  def pop() do
    {{:value, front}, rest} = :queue.out(Process.get(:q))
    Process.put(:q, rest)
    front
  end

  @spec top() :: integer
  def top() do
    {:value, front} = :queue.peek(Process.get(:q))
    front
  end

  @spec empty() :: boolean
  def empty() do
    :queue.is_empty(Process.get(:q))
  end

  defp rotate(q, 0), do: q

  defp rotate(q, n) do
    {{:value, front}, rest} = :queue.out(q)
    rotate(:queue.in(front, rest), n - 1)
  end
end
