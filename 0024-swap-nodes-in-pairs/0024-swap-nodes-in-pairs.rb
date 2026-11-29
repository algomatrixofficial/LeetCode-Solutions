=begin
Brute Force

def swap_pairs(head)
    v = []
    p = head
    while p
        v << p.val
        p = p.next
    end
    (0...v.size - 1).step(2) { |i| v[i], v[i + 1] = v[i + 1], v[i] }
    p = head
    v.each do |x|
        p.val = x
        p = p.next
    end
    head
end
=end

=begin
Better Approach

def swap_pairs(head)
    return head if head.nil? || head.next.nil?
    second = head.next
    head.next = swap_pairs(second.next)
    second.next = head
    second
end
=end

def swap_pairs(head)
    dummy = ListNode.new(0, head)
    prev = dummy
    while prev.next && prev.next.next
        a = prev.next
        b = a.next
        a.next = b.next
        b.next = a
        prev.next = b
        prev = a
    end
    dummy.next
end
