=begin
Brute Force

def is_palindrome(head)
    v = []
    while head
        v << head.val
        head = head.next
    end
    v == v.reverse
end
=end

=begin
Better Approach

def is_palindrome(head)
    st = []
    p = head
    while p
        st << p.val
        p = p.next
    end
    p = head
    while p
        return false if p.val != st.pop
        p = p.next
    end
    true
end
=end

def is_palindrome(head)
    slow = fast = head
    while fast && fast.next
        slow = slow.next
        fast = fast.next.next
    end
    prev = nil
    while slow
        nxt = slow.next
        slow.next = prev
        prev = slow
        slow = nxt
    end
    a, b = head, prev
    while b
        return false if a.val != b.val
        a, b = a.next, b.next
    end
    true
end
