/*
Brute Force

class Solution {
    fun removeElements(head: ListNode?, `val`: Int): ListNode? {
        val v = mutableListOf<Int>()
        var p = head
        while (p != null) {
            if (p.`val` != `val`) v.add(p.`val`)
            p = p.next
        }
        val dummy = ListNode(0)
        var cur = dummy
        for (x in v) {
            val node = ListNode(x)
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
    fun removeElements(head: ListNode?, `val`: Int): ListNode? {
        if (head == null) return null
        head.next = removeElements(head.next, `val`)
        return if (head.`val` == `val`) head.next else head
    }
}
*/

class Solution {
    fun removeElements(head: ListNode?, `val`: Int): ListNode? {
        val dummy = ListNode(0)
        dummy.next = head
        var cur = dummy
        while (cur.next != null) {
            if (cur.next!!.`val` == `val`) cur.next = cur.next!!.next
            else cur = cur.next!!
        }
        return dummy.next
    }
}
