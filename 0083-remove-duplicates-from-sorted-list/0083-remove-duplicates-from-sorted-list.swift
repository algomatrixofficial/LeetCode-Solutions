/*
Brute Force

class Solution {
    func deleteDuplicates(_ head: ListNode?) -> ListNode? {
        guard let head = head else { return nil }
        var vals = [head.val]
        var curr = head.next
        while let node = curr {
            if node.val != vals.last! { vals.append(node.val) }
            curr = node.next
        }
        let dummy = ListNode(0)
        var tail = dummy
        for val in vals {
            tail.next = ListNode(val)
            tail = tail.next!
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    func deleteDuplicates(_ head: ListNode?) -> ListNode? {
        guard let head = head, head.next != nil else { return head }
        head.next = deleteDuplicates(head.next)
        if head.val == head.next!.val { head.next = head.next!.next }
        return head
    }
}
*/

class Solution {
    func deleteDuplicates(_ head: ListNode?) -> ListNode? {
        var curr = head
        while let node = curr, let next = node.next {
            if node.val == next.val { node.next = next.next }
            else { curr = next }
        }
        return head
    }
}