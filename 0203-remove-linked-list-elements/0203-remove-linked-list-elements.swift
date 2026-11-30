/*
Brute Force

class Solution {
    func removeElements(_ head: ListNode?, _ val: Int) -> ListNode? {
        var v = [Int]()
        var p = head
        while let node = p {
            if node.val != val { v.append(node.val) }
            p = node.next
        }
        let dummy = ListNode(0)
        var cur = dummy
        for x in v {
            let node = ListNode(x)
            cur.next = node
            cur = node
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    func removeElements(_ head: ListNode?, _ val: Int) -> ListNode? {
        guard let head = head else { return nil }
        head.next = removeElements(head.next, val)
        return head.val == val ? head.next : head
    }
}
*/

class Solution {
    func removeElements(_ head: ListNode?, _ val: Int) -> ListNode? {
        let dummy = ListNode(0)
        dummy.next = head
        var cur = dummy
        while let nxt = cur.next {
            if nxt.val == val {
                cur.next = nxt.next
            } else {
                cur = nxt
            }
        }
        return dummy.next
    }
}
