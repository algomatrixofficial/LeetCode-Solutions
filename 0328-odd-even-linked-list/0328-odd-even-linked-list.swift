/*
Brute Force

class Solution {
    func oddEvenList(_ head: ListNode?) -> ListNode? {
        guard let head = head else { return nil }
        var values: [Int] = []
        var curr: ListNode? = head
        while let node = curr, let next = node.next {
            values.append(node.val)
            curr = next.next
        }
        if let node = curr { values.append(node.val) }
        curr = head.next
        while let node = curr, let next = node.next {
            values.append(node.val)
            curr = next.next
        }
        if let node = curr { values.append(node.val) }
        curr = head
        var i = 0
        while let node = curr {
            node.val = values[i]
            i += 1
            curr = node.next
        }
        return head
    }
}
*/

/*
Better Approach

class Solution {
    func oddEvenList(_ head: ListNode?) -> ListNode? {
        guard let head = head else { return nil }
        var odds: [ListNode] = [], evens: [ListNode] = []
        var curr: ListNode? = head
        var index = 1
        while let node = curr {
            if index % 2 == 1 { odds.append(node) } else { evens.append(node) }
            curr = node.next
            index += 1
        }
        let nodes = odds + evens
        for i in 0..<(nodes.count - 1) { nodes[i].next = nodes[i + 1] }
        nodes[nodes.count - 1].next = nil
        return nodes[0]
    }
}
*/

class Solution {
    func oddEvenList(_ head: ListNode?) -> ListNode? {
        guard let head = head, head.next != nil else { return head }
        var odd = head
        var even = head.next
        let evenHead = even
        while let e = even, let next = e.next {
            odd.next = next
            odd = next
            e.next = odd.next
            even = e.next
        }
        odd.next = evenHead
        return head
    }
}