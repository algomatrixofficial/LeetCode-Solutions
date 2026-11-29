/*
Brute Force

class Solution {
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        var v = [Int]()
        var p = list1
        while let node = p {
            v.append(node.val)
            p = node.next
        }
        p = list2
        while let node = p {
            v.append(node.val)
            p = node.next
        }
        v.sort()
        let dummy = ListNode(0)
        var cur = dummy
        for x in v {
            let node = ListNode(x)
            cur.next = node
            cur = node
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        guard let a = list1 else { return list2 }
        guard let b = list2 else { return list1 }
        if a.val <= b.val {
            a.next = mergeTwoLists(a.next, b)
            return a
        }
        b.next = mergeTwoLists(a, b.next)
        return b
    }
}
*/

class Solution {
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        var cur = dummy
        var a = list1, b = list2
        while let x = a, let y = b {
            if x.val <= y.val {
                cur.next = x
                cur = x
                a = x.next
            } else {
                cur.next = y
                cur = y
                b = y.next
            }
        }
        cur.next = a ?? b
        return dummy.next
    }
}
