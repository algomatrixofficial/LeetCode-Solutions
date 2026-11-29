/*
Brute Force

object Solution {
    def reverseKGroup(head: ListNode, k: Int): ListNode = {
        val v = scala.collection.mutable.ArrayBuffer[Int]()
        var p = head
        while (p != null) { v += p.x; p = p.next }
        var i = 0
        while (i + k <= v.length) {
            val part = v.slice(i, i + k).reverse
            for (j <- 0 until k) v(i + j) = part(j)
            i += k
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
    def reverseKGroup(head: ListNode, k: Int): ListNode = {
        var p = head
        for (_ <- 0 until k) {
            if (p == null) return head
            p = p.next
        }
        var prev = reverseKGroup(p, k)
        var cur = head
        for (_ <- 0 until k) {
            val nxt = cur.next
            cur.next = prev
            prev = cur
            cur = nxt
        }
        prev
    }
}
*/

object Solution {
    def reverseKGroup(head: ListNode, k: Int): ListNode = {
        val dummy = new ListNode(0, head)
        var groupPrev = dummy
        var done = false
        while (!done) {
            var kth = groupPrev
            var i = 0
            while (i < k && kth != null) {
                kth = kth.next
                i += 1
            }
            if (kth == null) {
                done = true
            } else {
                val groupNext = kth.next
                var prev = groupNext
                var cur = groupPrev.next
                while (cur != groupNext) {
                    val nxt = cur.next
                    cur.next = prev
                    prev = cur
                    cur = nxt
                }
                val first = groupPrev.next
                groupPrev.next = kth
                groupPrev = first
            }
        }
        dummy.next
    }
}
