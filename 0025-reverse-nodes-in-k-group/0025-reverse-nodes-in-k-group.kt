/*
Brute Force

class Solution {
    fun reverseKGroup(head: ListNode?, k: Int): ListNode? {
        val v = mutableListOf<Int>()
        var p = head
        while (p != null) {
            v.add(p.`val`)
            p = p.next
        }
        var i = 0
        while (i + k <= v.size) {
            v.subList(i, i + k).reverse()
            i += k
        }
        p = head
        for (x in v) {
            p!!.`val` = x
            p = p.next
        }
        return head
    }
}
*/

/*
Better Approach

class Solution {
    fun reverseKGroup(head: ListNode?, k: Int): ListNode? {
        var p = head
        repeat(k) {
            if (p == null) return head
            p = p!!.next
        }
        var prev = reverseKGroup(p, k)
        var cur = head
        repeat(k) {
            val nxt = cur!!.next
            cur!!.next = prev
            prev = cur
            cur = nxt
        }
        return prev
    }
}
*/

class Solution {
    fun reverseKGroup(head: ListNode?, k: Int): ListNode? {
        val dummy = ListNode(0)
        dummy.next = head
        var groupPrev = dummy
        while (true) {
            var kth: ListNode? = groupPrev
            var i = 0
            while (i < k && kth != null) {
                kth = kth.next
                i++
            }
            if (kth == null) break
            val groupNext = kth.next
            var prev = groupNext
            var cur = groupPrev.next
            while (cur != groupNext) {
                val nxt = cur!!.next
                cur.next = prev
                prev = cur
                cur = nxt
            }
            val first = groupPrev.next!!
            groupPrev.next = kth
            groupPrev = first
        }
        return dummy.next
    }
}
