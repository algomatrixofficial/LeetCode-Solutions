=begin
Brute Force

def delete_middle(head)
  return nil if head.next.nil?
  nodes = []
  curr = head
  while curr
    nodes << curr
    curr = curr.next
  end
  mid = nodes.size / 2
  nodes[mid - 1].next = nodes[mid].next
  head
end
=end

=begin
Better Approach

def delete_middle(head)
  return nil if head.next.nil?
  n = 0
  curr = head
  while curr
    n += 1
    curr = curr.next
  end
  curr = head
  (n / 2 - 1).times { curr = curr.next }
  curr.next = curr.next.next
  head
end
=end

def delete_middle(head)
  return nil if head.next.nil?
  slow = head
  fast = head.next.next
  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
  end
  slow.next = slow.next.next
  head
end