=begin
Brute Force

def sort_list(head)
  dummy = ListNode.new(0)
  curr = head
  while curr
    nxt = curr.next
    prev = dummy
    prev = prev.next while prev.next && prev.next.val < curr.val
    curr.next = prev.next
    prev.next = curr
    curr = nxt
  end
  dummy.next
end
=end

=begin
Better Approach

def sort_list(head)
  values = []
  curr = head
  while curr
    values << curr.val
    curr = curr.next
  end
  values.sort!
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

def sort_list(head)
  return head if head.nil? || head.next.nil?
  middle = find_middle(head)
  right = middle.next
  middle.next = nil
  left = sort_list(head)
  right = sort_list(right)
  merge(left, right)
end

def find_middle(head)
  slow = head
  fast = head.next
  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
  end
  slow
end

def merge(left, right)
  dummy = ListNode.new(0)
  tail = dummy
  while left && right
    if left.val <= right.val
      tail.next = left
      left = left.next
    else
      tail.next = right
      right = right.next
    end
    tail = tail.next
  end
  tail.next = left || right
  dummy.next
end