/*
Brute Force

object Solution {
    def isPalindrome(head: ListNode): Boolean = {
        val v = scala.collection.mutable.ArrayBuffer[Int]()
        var p = head
        while (p != null) { v += p.x; p = p.next }
        v == v.reverse
    }
}
*/

/*
Better Approach

object Solution {
    def isPalindrome(head: ListNode): Boolean = {
        val st = scala.collection.mutable.Stack[Int]()
        var p = head
        while (p != null) { st.push(p.x); p = p.next }
        p = head
        while (p != null) {
            if (p.x != st.pop()) return false
            p = p.next
        }
        true
    }
}
*/

object Solution {
    def isPalindrome(head: ListNode): Boolean = {
        var slow = head
        var fast = head
        while (fast != null && fast.next != null) {
            slow = slow.next
            fast = fast.next.next
        }
        var prev: ListNode = null
        while (slow != null) {
            val nxt = slow.next
            slow.next = prev
            prev = slow
            slow = nxt
        }
        var a = head
        var b = prev
        while (b != null) {
            if (a.x != b.x) return false
            a = a.next
            b = b.next
        }
        true
    }
}
