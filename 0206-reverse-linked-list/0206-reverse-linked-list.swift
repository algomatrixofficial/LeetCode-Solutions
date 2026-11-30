/*
Brute Force

class Solution {
    func reverseList(_ head: ListNode?) -> ListNode? {
        var v = [Int]()
        var p = head
        while let node = p {
            v.append(node.val)
            p = node.next
        }
        p = head
        for x in v.reversed() {
            p!.val = x
            p = p!.next
        }
        return head
    }
}
*/

/*
Better Approach

class Solution {
    func reverseList(_ head: ListNode?) -> ListNode? {
        guard let head = head, let next = head.next else { return head }
        let rest = reverseList(next)
        next.next = head
        head.next = nil
        return rest
    }
}
*/

class Solution {
    func reverseList(_ head: ListNode?) -> ListNode? {
        var prev: ListNode? = nil
        var cur = head
        while let node = cur {
            cur = node.next
            node.next = prev
            prev = node
        }
        return prev
    }
}
