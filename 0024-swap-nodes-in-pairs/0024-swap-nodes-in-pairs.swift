/*
Brute Force

class Solution {
    func swapPairs(_ head: ListNode?) -> ListNode? {
        var v = [Int]()
        var p = head
        while let node = p {
            v.append(node.val)
            p = node.next
        }
        var i = 0
        while i + 1 < v.count {
            v.swapAt(i, i + 1)
            i += 2
        }
        p = head
        for x in v {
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
    func swapPairs(_ head: ListNode?) -> ListNode? {
        guard let first = head, let second = first.next else { return head }
        first.next = swapPairs(second.next)
        second.next = first
        return second
    }
}
*/

class Solution {
    func swapPairs(_ head: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        dummy.next = head
        var prev = dummy
        while let a = prev.next, let b = a.next {
            a.next = b.next
            b.next = a
            prev.next = b
            prev = a
        }
        return dummy.next
    }
}
