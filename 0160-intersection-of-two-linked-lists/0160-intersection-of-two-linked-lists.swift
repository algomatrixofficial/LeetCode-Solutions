/*
Brute Force

class Solution {
    func getIntersectionNode(_ headA: ListNode?, _ headB: ListNode?) -> ListNode? {
        var seen = Set<ObjectIdentifier>()
        var a = headA
        while let node = a {
            seen.insert(ObjectIdentifier(node))
            a = node.next
        }
        var b = headB
        while let node = b {
            if seen.contains(ObjectIdentifier(node)) { return node }
            b = node.next
        }
        return nil
    }
}
*/

/*
Better Approach

class Solution {
    func getIntersectionNode(_ headA: ListNode?, _ headB: ListNode?) -> ListNode? {
        func length(_ head: ListNode?) -> Int {
            var count = 0
            var node = head
            while let n = node {
                count += 1
                node = n.next
            }
            return count
        }
        var lenA = length(headA), lenB = length(headB)
        var a = headA, b = headB
        while lenA > lenB { a = a?.next; lenA -= 1 }
        while lenB > lenA { b = b?.next; lenB -= 1 }
        while a !== b {
            a = a?.next
            b = b?.next
        }
        return a
    }
}
*/

class Solution {
    func getIntersectionNode(_ headA: ListNode?, _ headB: ListNode?) -> ListNode? {
        var a = headA
        var b = headB
        while a !== b {
            a = a == nil ? headB : a?.next
            b = b == nil ? headA : b?.next
        }
        return a
    }
}