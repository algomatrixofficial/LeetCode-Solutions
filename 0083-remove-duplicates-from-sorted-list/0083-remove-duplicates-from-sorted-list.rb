=begin
Brute Force

def delete_duplicates(head)
  return nil if head.nil?
  vals = [head.val]
  curr = head.next
  while curr
    vals << curr.val if curr.val != vals.last
    curr = curr.next
  end
  dummy = ListNode.new(0)
  tail = dummy
  vals.each do |val|
    tail.next = ListNode.new(val)
    tail = tail.next
  end
  dummy.next
end
=end

=begin
Better Approach

def delete_duplicates(head)
  return head if head.nil? || head.next.nil?
  head.next = delete_duplicates(head.next)
  head.next = head.next.next if head.val == head.next.val
  head
end
=end

def delete_duplicates(head)
  curr = head
  while curr && curr.next
    if curr.val == curr.next.val
      curr.next = curr.next.next
    else
      curr = curr.next
    end
  end
  head
end