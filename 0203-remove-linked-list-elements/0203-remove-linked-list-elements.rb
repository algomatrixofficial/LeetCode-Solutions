=begin
Brute Force

def remove_elements(head, val)
    v = []
    while head
        v << head.val if head.val != val
        head = head.next
    end
    dummy = ListNode.new(0)
    cur = dummy
    v.each do |x|
        cur.next = ListNode.new(x)
        cur = cur.next
    end
    dummy.next
end
=end

=begin
Better Approach

def remove_elements(head, val)
    return nil if head.nil?
    head.next = remove_elements(head.next, val)
    head.val == val ? head.next : head
end
=end

def remove_elements(head, val)
    dummy = ListNode.new(0, head)
    cur = dummy
    while cur.next
        if cur.next.val == val
            cur.next = cur.next.next
        else
            cur = cur.next
        end
    end
    dummy.next
end
