=begin
Brute Force

def reverse_list(head)
    v = []
    p = head
    while p
        v << p.val
        p = p.next
    end
    p = head
    v.reverse.each do |x|
        p.val = x
        p = p.next
    end
    head
end
=end

=begin
Better Approach

def reverse_list(head)
    return head if head.nil? || head.next.nil?
    rest = reverse_list(head.next)
    head.next.next = head
    head.next = nil
    rest
end
=end

def reverse_list(head)
    prev = nil
    while head
        nxt = head.next
        head.next = prev
        prev = head
        head = nxt
    end
    prev
end
