/*
Brute Force

class Solution {
    fun swapPairs(head: ListNode?): ListNode? {
        val v = mutableListOf<Int>()
        var p = head
        while (p != null) {
            v.add(p.`val`)
            p = p.next
        }
        var i = 0
        while (i + 1 < v.size) {
            val t = v[i]
            v[i] = v[i + 1]
            v[i + 1] = t
            i += 2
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
    fun swapPairs(head: ListNode?): ListNode? {
        if (head?.next == null) return head
        val second = head.next!!
        head.next = swapPairs(second.next)
        second.next = head
        return second
    }
}
*/

class Solution {
    fun swapPairs(head: ListNode?): ListNode? {
        val dummy = ListNode(0)
        dummy.next = head
        var prev = dummy
        while (prev.next != null && prev.next!!.next != null) {
            val a = prev.next!!
            val b = a.next!!
            a.next = b.next
            b.next = a
            prev.next = b
            prev = a
        }
        return dummy.next
    }
}
