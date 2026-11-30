/*
Brute Force

class Solution {
    fun reverseList(head: ListNode?): ListNode? {
        val v = mutableListOf<Int>()
        var p = head
        while (p != null) {
            v.add(p.`val`)
            p = p.next
        }
        p = head
        for (i in v.indices.reversed()) {
            p!!.`val` = v[i]
            p = p.next
        }
        return head
    }
}
*/

/*
Better Approach

class Solution {
    fun reverseList(head: ListNode?): ListNode? {
        if (head?.next == null) return head
        val rest = reverseList(head.next)
        head.next!!.next = head
        head.next = null
        return rest
    }
}
*/

class Solution {
    fun reverseList(head: ListNode?): ListNode? {
        var prev: ListNode? = null
        var cur = head
        while (cur != null) {
            val nxt = cur.next
            cur.next = prev
            prev = cur
            cur = nxt
        }
        return prev
    }
}
