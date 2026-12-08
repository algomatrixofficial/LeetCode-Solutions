/*
Brute Force

class Solution {
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        var count = 0
        var curr = head
        while let node = curr {
            count += 1
            curr = node.next
        }
        if count == n { return head?.next }
        var node = head!
        for _ in 0..<(count - n - 1) { node = node.next! }
        node.next = node.next?.next
        return head
    }
}
*/

/*
Better Approach

class Solution {
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        var nodes: [ListNode] = []
        var curr = head
        while let node = curr {
            nodes.append(node)
            curr = node.next
        }
        let index = nodes.count - n
        if index == 0 { return head?.next }
        nodes[index - 1].next = nodes[index].next
        return head
    }
}
*/

class Solution {
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        let dummy = ListNode(0, head)
        var slow: ListNode = dummy
        var fast: ListNode = dummy
        for _ in 0..<n { fast = fast.next! }
        while let next = fast.next {
            slow = slow.next!
            fast = next
        }
        slow.next = slow.next?.next
        return dummy.next
    }
}