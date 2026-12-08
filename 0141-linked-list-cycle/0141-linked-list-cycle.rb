=begin
Brute Force

def hasCycle(head)
  curr = head
  while curr
    check = head
    loop do
      return true if curr.next.equal?(check)
      break if check.equal?(curr)
      check = check.next
    end
    curr = curr.next
  end
  false
end
=end

=begin
Better Approach

def hasCycle(head)
  visited = {}.compare_by_identity
  curr = head
  while curr
    return true if visited[curr]
    visited[curr] = true
    curr = curr.next
  end
  false
end
=end

def hasCycle(head)
  slow = fast = head
  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
    return true if slow.equal?(fast)
  end
  false
end