=begin
Brute Force

def merge_k_lists(lists)
  values = []
  lists.each do |head|
    curr = head
    while curr
      values << curr.val
      curr = curr.next
    end
  end
  values.sort!
  dummy = ListNode.new(0)
  tail = dummy
  values.each do |val|
    tail.next = ListNode.new(val)
    tail = tail.next
  end
  dummy.next
end
=end

=begin
Better Approach

def merge_two(first, second)
  dummy = ListNode.new(0)
  tail = dummy
  while first && second
    if first.val <= second.val
      tail.next = first
      first = first.next
    else
      tail.next = second
      second = second.next
    end
    tail = tail.next
  end
  tail.next = first || second
  dummy.next
end

def merge_k_lists(lists)
  result = nil
  lists.each { |head| result = merge_two(result, head) }
  result
end
=end

def merge_k_lists(lists)
  heap = []
  push = lambda do |node|
    heap << node
    i = heap.size - 1
    while i > 0
      p = (i - 1) / 2
      break if heap[p].val <= heap[i].val
      heap[p], heap[i] = heap[i], heap[p]
      i = p
    end
  end
  pop = lambda do
    top = heap[0]
    last = heap.pop
    unless heap.empty?
      heap[0] = last
      i = 0
      loop do
        l = 2 * i + 1
        r = l + 1
        m = i
        m = l if l < heap.size && heap[l].val < heap[m].val
        m = r if r < heap.size && heap[r].val < heap[m].val
        break if m == i
        heap[m], heap[i] = heap[i], heap[m]
        i = m
      end
    end
    top
  end
  lists.each { |head| push.call(head) if head }
  dummy = ListNode.new(0)
  tail = dummy
  until heap.empty?
    smallest = pop.call
    tail.next = smallest
    tail = smallest
    push.call(smallest.next) if smallest.next
  end
  dummy.next
end
