=begin
Brute Force

def rotate_right(head, k)
  return head if head.nil? || head.next.nil?
  k.times do
    prev = head
    prev = prev.next while prev.next.next
    last = prev.next
    prev.next = nil
    last.next = head
    head = last
  end
  head
end
=end

=begin
Better Approach

def rotate_right(head, k)
  return head if head.nil? || head.next.nil?
  n = 0
  curr = head
  while curr
    n += 1
    curr = curr.next
  end
  (k % n).times do
    prev = head
    prev = prev.next while prev.next.next
    last = prev.next
    prev.next = nil
    last.next = head
    head = last
  end
  head
end
=end

def rotate_right(head, k)
  return head if head.nil? || head.next.nil?
  len = 1
  tail = head
  while tail.next
    tail = tail.next
    len += 1
  end
  k %= len
  return head if k == 0
  tail.next = head
  new_tail = head
  (len - k - 1).times { new_tail = new_tail.next }
  head = new_tail.next
  new_tail.next = nil
  head
end