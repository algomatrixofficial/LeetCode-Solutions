=begin
Brute Force

def remove_nth_from_end(head, n)
  count = 0
  curr = head
  while curr
    count += 1
    curr = curr.next
  end
  return head.next if count == n
  curr = head
  (count - n - 1).times { curr = curr.next }
  curr.next = curr.next.next
  head
end
=end

=begin
Better Approach

def remove_nth_from_end(head, n)
  nodes = []
  curr = head
  while curr
    nodes << curr
    curr = curr.next
  end
  index = nodes.length - n
  return head.next if index == 0
  nodes[index - 1].next = nodes[index].next
  head
end
=end

def remove_nth_from_end(head, n)
  dummy = ListNode.new(0, head)
  slow = fast = dummy
  n.times { fast = fast.next }
  while fast.next
    slow = slow.next
    fast = fast.next
  end
  slow.next = slow.next.next
  dummy.next
end