/*
Brute Force

object Solution {
    def reverseList(head: ListNode): ListNode = {
        val v = scala.collection.mutable.ArrayBuffer[Int]()
        var p = head
        while (p != null) { v += p.x; p = p.next }
        p = head
        for (x <- v.reverse) {
            p.x = x
            p = p.next
        }
        head
    }
}
*/

/*
Better Approach

object Solution {
    def reverseList(head: ListNode): ListNode = {
        if (head == null || head.next == null) return head
        val rest = reverseList(head.next)
        head.next.next = head
        head.next = null
        rest
    }
}
*/

object Solution {
    def reverseList(head: ListNode): ListNode = {
        var prev: ListNode = null
        var cur = head
        while (cur != null) {
            val nxt = cur.next
            cur.next = prev
            prev = cur
            cur = nxt
        }
        prev
    }
}
