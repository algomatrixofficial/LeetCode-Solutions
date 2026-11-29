/*
Brute Force

class Solution {
    func reverseKGroup(_ head: ListNode?, _ k: Int) -> ListNode? {
        var v = [Int]()
        var p = head
        while let node = p {
            v.append(node.val)
            p = node.next
        }
        var i = 0
        while i + k <= v.count {
            v[i..<i + k].reverse()
            i += k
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
    func reverseKGroup(_ head: ListNode?, _ k: Int) -> ListNode? {
        var p = head
        for _ in 0..<k {
            if p == nil { return head }
            p = p!.next
        }
        var prev = reverseKGroup(p, k)
        var cur = head
        for _ in 0..<k {
            let nxt = cur!.next
            cur!.next = prev
            prev = cur
            cur = nxt
        }
        return prev
    }
}
*/

class Solution {
    func reverseKGroup(_ head: ListNode?, _ k: Int) -> ListNode? {
        let dummy = ListNode(0)
        dummy.next = head
        var groupPrev = dummy
        while true {
            var kth: ListNode? = groupPrev
            var i = 0
            while i < k && kth != nil {
                kth = kth!.next
                i += 1
            }
            guard let last = kth else { break }
            let groupNext = last.next
            var prev = groupNext
            var cur = groupPrev.next
            while cur !== groupNext {
                let nxt = cur!.next
                cur!.next = prev
                prev = cur
                cur = nxt
            }
            let first = groupPrev.next!
            groupPrev.next = last
            groupPrev = first
        }
        return dummy.next
    }
}
