=begin
Brute Force

class MyLinkedList
  def initialize
    @arr = []
  end

  def get(index)
    index < @arr.size ? @arr[index] : -1
  end

  def add_at_head(val)
    add_at_index(0, val)
  end

  def add_at_tail(val)
    add_at_index(@arr.size, val)
  end

  def add_at_index(index, val)
    @arr.insert(index, val) if index <= @arr.size
  end

  def delete_at_index(index)
    @arr.delete_at(index) if index < @arr.size
  end
end
=end

=begin
Better Approach

class SinglyNode
  attr_accessor :val, :next
  def initialize(val = 0, nxt = nil)
    @val = val
    @next = nxt
  end
end

class MyLinkedList
  def initialize
    @dummy = SinglyNode.new
    @size = 0
  end

  def get(index)
    return -1 if index >= @size
    curr = @dummy.next
    index.times { curr = curr.next }
    curr.val
  end

  def add_at_head(val)
    add_at_index(0, val)
  end

  def add_at_tail(val)
    add_at_index(@size, val)
  end

  def add_at_index(index, val)
    return if index > @size
    prev = @dummy
    index.times { prev = prev.next }
    prev.next = SinglyNode.new(val, prev.next)
    @size += 1
  end

  def delete_at_index(index)
    return if index >= @size
    prev = @dummy
    index.times { prev = prev.next }
    prev.next = prev.next.next
    @size -= 1
  end
end
=end

class DoublyNode
  attr_accessor :val, :prev, :next
  def initialize(val = 0)
    @val = val
    @prev = nil
    @next = nil
  end
end

class MyLinkedList
  def initialize
    @head = DoublyNode.new
    @tail = DoublyNode.new
    @head.next = @tail
    @tail.prev = @head
    @size = 0
  end

  def node_at(index)
    if index < @size - index
      curr = @head.next
      index.times { curr = curr.next }
    else
      curr = @tail.prev
      (@size - 1 - index).times { curr = curr.prev }
    end
    curr
  end

  def get(index)
    return -1 if index >= @size
    node_at(index).val
  end

  def add_at_head(val)
    add_at_index(0, val)
  end

  def add_at_tail(val)
    add_at_index(@size, val)
  end

  def add_at_index(index, val)
    return if index > @size
    after = index == @size ? @tail : node_at(index)
    before = after.prev
    node = DoublyNode.new(val)
    node.prev = before
    node.next = after
    before.next = node
    after.prev = node
    @size += 1
  end

  def delete_at_index(index)
    return if index >= @size
    node = node_at(index)
    node.prev.next = node.next
    node.next.prev = node.prev
    @size -= 1
  end
end