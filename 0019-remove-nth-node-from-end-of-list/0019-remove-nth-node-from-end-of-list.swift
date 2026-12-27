/*
Brute Force

class Solution {
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        var count = 0
        var curr = head
        while curr != nil {
            count += 1
            curr = curr!.next
        }
        if count == n { return head!.next }
        curr = head
        for _ in 0..<(count - n - 1) { curr = curr!.next }
        curr!.next = curr!.next!.next
        return head
    }
}
*/

/*
Better Approach

class Solution {
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        var nodes = [ListNode]()
        var curr = head
        while let node = curr {
            nodes.append(node)
            curr = node.next
        }
        let index = nodes.count - n
        if index == 0 { return head!.next }
        nodes[index - 1].next = nodes[index].next
        return head
    }
}
*/

class Solution {
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        let dummy = ListNode(0)
        dummy.next = head
        var slow = dummy, fast = dummy
        for _ in 0..<n { fast = fast.next! }
        while let next = fast.next {
            slow = slow.next!
            fast = next
        }
        slow.next = slow.next!.next
        return dummy.next
    }
}
