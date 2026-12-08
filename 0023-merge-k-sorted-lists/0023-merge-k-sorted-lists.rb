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

def merge_k_lists(lists)
  result = nil
  lists.each { |head| result = merge_two(result, head) }
  result
end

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
=end

def merge_k_lists(lists)
  heap = []
  push = lambda do |node|
    heap << node
    i = heap.size - 1
    while i > 0
      parent = (i - 1) / 2
      break if heap[parent].val <= heap[i].val
      heap[parent], heap[i] = heap[i], heap[parent]
      i = parent
    end
  end
  pop = lambda do
    top = heap[0]
    last = heap.pop
    unless heap.empty?
      heap[0] = last
      i = 0
      loop do
        left = 2 * i + 1
        right = left + 1
        smallest = i
        smallest = left if left < heap.size && heap[left].val < heap[smallest].val
        smallest = right if right < heap.size && heap[right].val < heap[smallest].val
        break if smallest == i
        heap[smallest], heap[i] = heap[i], heap[smallest]
        i = smallest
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