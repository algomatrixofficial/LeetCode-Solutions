/*
Brute Force

class Solution {
    func rotateRight(_ head: ListNode?, _ k: Int) -> ListNode? {
        guard var first = head, first.next != nil else { return head }
        for _ in 0..<k {
            var prev = first
            while prev.next!.next != nil { prev = prev.next! }
            let last = prev.next!
            prev.next = nil
            last.next = first
            first = last
        }
        return first
    }
}
*/

/*
Better Approach

class Solution {
    func rotateRight(_ head: ListNode?, _ k: Int) -> ListNode? {
        guard var first = head, first.next != nil else { return head }
        var n = 0
        var curr = head
        while let node = curr {
            n += 1
            curr = node.next
        }
        for _ in 0..<(k % n) {
            var prev = first
            while prev.next!.next != nil { prev = prev.next! }
            let last = prev.next!
            prev.next = nil
            last.next = first
            first = last
        }
        return first
    }
}
*/

class Solution {
    func rotateRight(_ head: ListNode?, _ k: Int) -> ListNode? {
        guard let head = head, head.next != nil else { return head }
        var len = 1
        var tail = head
        while let next = tail.next {
            tail = next
            len += 1
        }
        let steps = k % len
        if steps == 0 { return head }
        tail.next = head
        var newTail = head
        for _ in 0..<(len - steps - 1) { newTail = newTail.next! }
        let newHead = newTail.next
        newTail.next = nil
        return newHead
    }
}