=begin
Brute Force

def detectCycle(head)
  curr = head
  while curr
    check = head
    loop do
      return check if curr.next.equal?(check)
      break if check.equal?(curr)
      check = check.next
    end
    curr = curr.next
  end
  nil
end
=end

=begin
Better Approach

def detectCycle(head)
  visited = {}.compare_by_identity
  curr = head
  while curr
    return curr if visited[curr]
    visited[curr] = true
    curr = curr.next
  end
  nil
end
=end

def detectCycle(head)
  slow = fast = head
  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
    if slow.equal?(fast)
      slow = head
      until slow.equal?(fast)
        slow = slow.next
        fast = fast.next
      end
      return slow
    end
  end
  nil
end