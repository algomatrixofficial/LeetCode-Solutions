=begin
Brute Force

def reorder_list(head)
    cur = head
    while cur && cur.next && cur.next.next
        prev = cur
        prev = prev.next while prev.next.next
        last = prev.next
        prev.next = nil
        last.next = cur.next
        cur.next = last
        cur = last.next
    end
end
=end

=begin
Better Approach

def reorder_list(head)
    nodes = []
    p = head
    while p
        nodes << p
        p = p.next
    end
    i, j = 0, nodes.size - 1
    while i < j
        nodes[i].next = nodes[j]
        i += 1
        break if i == j
        nodes[j].next = nodes[i]
        j -= 1
    end
    nodes[i].next = nil
end
=end

def reorder_list(head)
    slow = fast = head
    while fast.next && fast.next.next
        slow = slow.next
        fast = fast.next.next
    end
    prev = nil
    cur = slow.next
    slow.next = nil
    while cur
        nxt = cur.next
        cur.next = prev
        prev = cur
        cur = nxt
    end
    first, second = head, prev
    while second
        a, b = first.next, second.next
        first.next = second
        second.next = a
        first, second = a, b
    end
    nil
end
