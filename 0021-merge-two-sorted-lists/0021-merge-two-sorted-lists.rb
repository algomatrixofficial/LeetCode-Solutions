=begin
Brute Force

def merge_two_lists(list1, list2)
    v = []
    [list1, list2].each do |p|
        while p
            v << p.val
            p = p.next
        end
    end
    v.sort!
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

def merge_two_lists(list1, list2)
    return list2 if list1.nil?
    return list1 if list2.nil?
    if list1.val <= list2.val
        list1.next = merge_two_lists(list1.next, list2)
        list1
    else
        list2.next = merge_two_lists(list1, list2.next)
        list2
    end
end
=end

def merge_two_lists(list1, list2)
    dummy = ListNode.new(0)
    cur = dummy
    while list1 && list2
        if list1.val <= list2.val
            cur.next = list1
            list1 = list1.next
        else
            cur.next = list2
            list2 = list2.next
        end
        cur = cur.next
    end
    cur.next = list1 || list2
    dummy.next
end
