=begin
Brute Force

def reverse_k_group(head, k)
    v = []
    p = head
    while p
        v << p.val
        p = p.next
    end
    i = 0
    while i + k <= v.size
        v[i, k] = v[i, k].reverse
        i += k
    end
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

def reverse_k_group(head, k)
    p = head
    k.times do
        return head if p.nil?
        p = p.next
    end
    prev = reverse_k_group(p, k)
    cur = head
    k.times do
        nxt = cur.next
        cur.next = prev
        prev = cur
        cur = nxt
    end
    prev
end
=end

def reverse_k_group(head, k)
    dummy = ListNode.new(0, head)
    group_prev = dummy
    loop do
        kth = group_prev
        k.times do
            kth = kth.next
            break if kth.nil?
        end
        break if kth.nil?
        group_next = kth.next
        prev = group_next
        cur = group_prev.next
        while cur != group_next
            nxt = cur.next
            cur.next = prev
            prev = cur
            cur = nxt
        end
        first = group_prev.next
        group_prev.next = kth
        group_prev = first
    end
    dummy.next
end
