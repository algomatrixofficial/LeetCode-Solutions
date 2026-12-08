/*
Brute Force

class Solution {
    func middleNode(_ head: ListNode?) -> ListNode? {
        var nodes: [ListNode] = []
        var curr = head
        while let node = curr {
            nodes.append(node)
            curr = node.next
        }
        return nodes[nodes.count / 2]
    }
}
*/

/*
Better Approach

class Solution {
    func middleNode(_ head: ListNode?) -> ListNode? {
        var n = 0
        var curr = head
        while let node = curr {
            n += 1
            curr = node.next
        }
        curr = head
        for _ in 0..<(n / 2) { curr = curr?.next }
        return curr
    }
}
*/

class Solution {
    func middleNode(_ head: ListNode?) -> ListNode? {
        var slow = head
        var fast = head
        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
        }
        return slow
    }
}