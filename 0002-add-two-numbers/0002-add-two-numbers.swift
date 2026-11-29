/*
Brute Force

class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        var a = [Int](), b = [Int]()
        var p = l1
        while let node = p {
            a.append(node.val)
            p = node.next
        }
        p = l2
        while let node = p {
            b.append(node.val)
            p = node.next
        }
        var sum = [Int]()
        var carry = 0
        for i in 0..<max(a.count, b.count) {
            let s = carry + (i < a.count ? a[i] : 0) + (i < b.count ? b[i] : 0)
            sum.append(s % 10)
            carry = s / 10
        }
        if carry > 0 { sum.append(carry) }
        let dummy = ListNode(0)
        var cur = dummy
        for d in sum {
            let node = ListNode(d)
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
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        return add(l1, l2, 0)
    }

    func add(_ a: ListNode?, _ b: ListNode?, _ carry: Int) -> ListNode? {
        if a == nil && b == nil && carry == 0 { return nil }
        let s = carry + (a?.val ?? 0) + (b?.val ?? 0)
        let node = ListNode(s % 10)
        node.next = add(a?.next, b?.next, s / 10)
        return node
    }
}
*/

class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        var cur = dummy
        var p = l1, q = l2
        var carry = 0
        while p != nil || q != nil || carry != 0 {
            var s = carry
            if let node = p {
                s += node.val
                p = node.next
            }
            if let node = q {
                s += node.val
                q = node.next
            }
            let node = ListNode(s % 10)
            cur.next = node
            cur = node
            carry = s / 10
        }
        return dummy.next
    }
}
