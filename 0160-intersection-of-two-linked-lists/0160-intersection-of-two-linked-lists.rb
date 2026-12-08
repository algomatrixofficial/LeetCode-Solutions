=begin
Brute Force

def getIntersectionNode(headA, headB)
  seen = {}.compare_by_identity
  a = headA
  while a
    seen[a] = true
    a = a.next
  end
  b = headB
  while b
    return b if seen[b]
    b = b.next
  end
  nil
end
=end

=begin
Better Approach

def getIntersectionNode(headA, headB)
  length = lambda do |node|
    count = 0
    while node
      count += 1
      node = node.next
    end
    count
  end
  len_a = length.call(headA)
  len_b = length.call(headB)
  a = headA
  b = headB
  while len_a > len_b
    a = a.next
    len_a -= 1
  end
  while len_b > len_a
    b = b.next
    len_b -= 1
  end
  until a.equal?(b)
    a = a.next
    b = b.next
  end
  a
end
=end

def getIntersectionNode(headA, headB)
  a = headA
  b = headB
  until a.equal?(b)
    a = a.nil? ? headB : a.next
    b = b.nil? ? headA : b.next
  end
  a
end