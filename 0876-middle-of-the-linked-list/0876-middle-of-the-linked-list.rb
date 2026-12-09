=begin
Brute Force

def middle_node(head)
  nodes = []
  curr = head
  while curr
    nodes << curr
    curr = curr.next
  end
  nodes[nodes.size / 2]
end
=end

=begin
Better Approach

def middle_node(head)
  n = 0
  curr = head
  while curr
    n += 1
    curr = curr.next
  end
  curr = head
  (n / 2).times { curr = curr.next }
  curr
end
=end

def middle_node(head)
  slow = fast = head
  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
  end
  slow
end