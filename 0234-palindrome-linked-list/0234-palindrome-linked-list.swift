/*
Brute Force

class Solution {
    func isPalindrome(_ head: ListNode?) -> Bool {
        var v = [Int]()
        var p = head
        while let node = p {
            v.append(node.val)
            p = node.next
        }
        return v == v.reversed()
    }
}
*/

/*
Better Approach

class Solution {
    func isPalindrome(_ head: ListNode?) -> Bool {
        var st = [Int]()
        var p = head
        while let node = p {
            st.append(node.val)
            p = node.next
        }
        p = head
        while let node = p {
            if node.val != st.removeLast() { return false }
            p = node.next
        }
        return true
    }
}
*/

class Solution {
    func isPalindrome(_ head: ListNode?) -> Bool {
        var slow = head, fast = head
        while let f = fast, let n = f.next {
            slow = slow?.next
            fast = n.next
        }
        var prev: ListNode? = nil
        while let s = slow {
            let nxt = s.next
            s.next = prev
            prev = s
            slow = nxt
        }
        var a = head, b = prev
        while let y = b, let x = a {
            if x.val != y.val { return false }
            a = x.next
            b = y.next
        }
        return true
    }
}
