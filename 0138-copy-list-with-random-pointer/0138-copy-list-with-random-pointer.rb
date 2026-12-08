=begin
Brute Force

def copyRandomList(head)
  return nil if head.nil?
  copy_head = Node.new(head.val)
  tail = copy_head
  curr = head.next
  while curr
    tail.next = Node.new(curr.val)
    tail = tail.next
    curr = curr.next
  end
  curr = head
  copy = copy_head
  while curr
    if curr.random
      index = 0
      walker = head
      until walker.equal?(curr.random)
        walker = walker.next
        index += 1
      end
      target = copy_head
      index.times { target = target.next }
      copy.random = target
    end
    curr = curr.next
    copy = copy.next
  end
  copy_head
end
=end

=begin
Better Approach

def copyRandomList(head)
  map = { nil => nil }
  map.compare_by_identity
  curr = head
  while curr
    map[curr] = Node.new(curr.val)
    curr = curr.next
  end
  curr = head
  while curr
    map[curr].next = map[curr.next]
    map[curr].random = map[curr.random]
    curr = curr.next
  end
  map[head]
end
=end

def copyRandomList(head)
  return nil if head.nil?
  curr = head
  while curr
    copy = Node.new(curr.val)
    copy.next = curr.next
    curr.next = copy
    curr = copy.next
  end
  curr = head
  while curr
    curr.next.random = curr.random.next if curr.random
    curr = curr.next.next
  end
  copy_head = head.next
  curr = head
  while curr
    copy = curr.next
    curr.next = copy.next
    copy.next = copy.next.next if copy.next
    curr = curr.next
  end
  copy_head
end