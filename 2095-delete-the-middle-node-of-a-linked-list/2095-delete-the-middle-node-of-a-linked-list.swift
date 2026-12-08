/*
Brute Force

class Solution {
    func deleteMiddle(_ head: ListNode?) -> ListNode? {
        guard let head = head, head.next != nil else { return nil }
        var nodes: [ListNode] = []
        var curr: ListNode? = head
        while let node = curr {
            nodes.append(node)
            curr = node.next
        }
        let mid = nodes.count / 2
        nodes[mid - 1].next = nodes[mid].next
        return head
    }
}
*/

/*
Better Approach

class Solution {
    func deleteMiddle(_ head: ListNode?) -> ListNode? {
        guard let head = head, head.next != nil else { return nil }
        var n = 0
        var curr: ListNode? = head
        while let node = curr {
            n += 1
            curr = node.next
        }
        var node = head
        for _ in 0..<(n / 2 - 1) { node = node.next! }
        node.next = node.next?.next
        return head
    }
}
*/

class Solution {
    func deleteMiddle(_ head: ListNode?) -> ListNode? {
        guard let head = head, head.next != nil else { return nil }
        var slow = head
        var fast = head.next?.next
        while let f = fast, let fn = f.next {
            slow = slow.next!
            fast = fn.next
        }
        slow.next = slow.next?.next
        return head
    }
}