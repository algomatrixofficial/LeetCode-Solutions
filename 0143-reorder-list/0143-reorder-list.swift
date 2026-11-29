/*
Brute Force

class Solution {
    func reorderList(_ head: ListNode?) {
        var cur = head
        while let c = cur, let n1 = c.next, n1.next != nil {
            var prev = c
            while prev.next!.next != nil { prev = prev.next! }
            let last = prev.next!
            prev.next = nil
            last.next = c.next
            c.next = last
            cur = last.next
        }
    }
}
*/

/*
Better Approach

class Solution {
    func reorderList(_ head: ListNode?) {
        var nodes = [ListNode]()
        var p = head
        while let node = p {
            nodes.append(node)
            p = node.next
        }
        var i = 0, j = nodes.count - 1
        while i < j {
            nodes[i].next = nodes[j]
            i += 1
            if i == j { break }
            nodes[j].next = nodes[i]
            j -= 1
        }
        nodes[i].next = nil
    }
}
*/

class Solution {
    func reorderList(_ head: ListNode?) {
        guard let head = head else { return }
        var slow = head, fast = head
        while let n1 = fast.next, let n2 = n1.next {
            slow = slow.next!
            fast = n2
        }
        var prev: ListNode? = nil
        var cur = slow.next
        slow.next = nil
        while let c = cur {
            let nxt = c.next
            c.next = prev
            prev = c
            cur = nxt
        }
        var first: ListNode? = head
        var second = prev
        while let s = second, let f = first {
            let a = f.next, b = s.next
            f.next = s
            s.next = a
            first = a
            second = b
        }
    }
}
