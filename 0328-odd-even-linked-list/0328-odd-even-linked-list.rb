=begin
Brute Force

def odd_even_list(head)
  return head if head.nil?
  values = []
  curr = head
  while curr && curr.next
    values << curr.val
    curr = curr.next.next
  end
  values << curr.val if curr
  curr = head.next
  while curr && curr.next
    values << curr.val
    curr = curr.next.next
  end
  values << curr.val if curr
  curr = head
  i = 0
  while curr
    curr.val = values[i]
    i += 1
    curr = curr.next
  end
  head
end
=end

=begin
Better Approach

def odd_even_list(head)
  return head if head.nil?
  odds = []
  evens = []
  curr = head
  index = 1
  while curr
    index.odd? ? odds << curr : evens << curr
    curr = curr.next
    index += 1
  end
  nodes = odds + evens
  (0...nodes.size - 1).each { |i| nodes[i].next = nodes[i + 1] }
  nodes[-1].next = nil
  nodes[0]
end
=end

def odd_even_list(head)
  return head if head.nil? || head.next.nil?
  odd = head
  even = head.next
  even_head = even
  while even && even.next
    odd.next = even.next
    odd = odd.next
    even.next = odd.next
    even = even.next
  end
  odd.next = even_head
  head
end