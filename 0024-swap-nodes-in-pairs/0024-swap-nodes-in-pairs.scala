/*
Brute Force

object Solution {
    def swapPairs(head: ListNode): ListNode = {
        val v = scala.collection.mutable.ArrayBuffer[Int]()
        var p = head
        while (p != null) { v += p.x; p = p.next }
        var i = 0
        while (i + 1 < v.length) {
            val t = v(i)
            v(i) = v(i + 1)
            v(i + 1) = t
            i += 2
        }
        p = head
        for (x <- v) {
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
    def swapPairs(head: ListNode): ListNode = {
        if (head == null || head.next == null) return head
        val second = head.next
        head.next = swapPairs(second.next)
        second.next = head
        second
    }
}
*/

object Solution {
    def swapPairs(head: ListNode): ListNode = {
        val dummy = new ListNode(0, head)
        var prev = dummy
        while (prev.next != null && prev.next.next != null) {
            val a = prev.next
            val b = a.next
            a.next = b.next
            b.next = a
            prev.next = b
            prev = a
        }
        dummy.next
    }
}
