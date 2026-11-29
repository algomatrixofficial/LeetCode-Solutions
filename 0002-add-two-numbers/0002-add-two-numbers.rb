=begin
Brute Force

def add_two_numbers(l1, l2)
    a = []
    b = []
    while l1
        a << l1.val
        l1 = l1.next
    end
    while l2
        b << l2.val
        l2 = l2.next
    end
    sum = []
    carry = 0
    [a.size, b.size].max.times do |i|
        s = carry + (a[i] || 0) + (b[i] || 0)
        sum << s % 10
        carry = s / 10
    end
    sum << carry if carry > 0
    dummy = ListNode.new(0)
    cur = dummy
    sum.each do |d|
        cur.next = ListNode.new(d)
        cur = cur.next
    end
    dummy.next
end
=end

=begin
Better Approach

def add(a, b, carry)
    return nil if a.nil? && b.nil? && carry == 0
    s = carry + (a ? a.val : 0) + (b ? b.val : 0)
    node = ListNode.new(s % 10)
    node.next = add(a && a.next, b && b.next, s / 10)
    node
end

def add_two_numbers(l1, l2)
    add(l1, l2, 0)
end
=end

def add_two_numbers(l1, l2)
    dummy = ListNode.new(0)
    cur = dummy
    carry = 0
    while l1 || l2 || carry != 0
        s = carry
        if l1
            s += l1.val
            l1 = l1.next
        end
        if l2
            s += l2.val
            l2 = l2.next
        end
        cur.next = ListNode.new(s % 10)
        cur = cur.next
        carry = s / 10
    end
    dummy.next
end
