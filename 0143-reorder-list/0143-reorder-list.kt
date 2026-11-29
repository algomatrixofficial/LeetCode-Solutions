/*
Brute Force

class Solution {
    fun reorderList(head: ListNode?): Unit {
        var cur = head
        while (cur?.next?.next != null) {
            var prev = cur
            while (prev!!.next!!.next != null) prev = prev.next
            val last = prev.next!!
            prev.next = null
            last.next = cur.next
            cur.next = last
            cur = last.next
        }
    }
}
*/

/*
Better Approach

class Solution {
    fun reorderList(head: ListNode?): Unit {
        val nodes = mutableListOf<ListNode>()
        var p = head
        while (p != null) {
            nodes.add(p)
            p = p.next
        }
        var i = 0
        var j = nodes.size - 1
        while (i < j) {
            nodes[i].next = nodes[j]
            i++
            if (i == j) break
            nodes[j].next = nodes[i]
            j--
        }
        nodes[i].next = null
    }
}
*/

class Solution {
    fun reorderList(head: ListNode?): Unit {
        if (head == null) return
        var slow: ListNode = head
        var fast: ListNode = head
        while (fast.next != null && fast.next!!.next != null) {
            slow = slow.next!!
            fast = fast.next!!.next!!
        }
        var prev: ListNode? = null
        var cur = slow.next
        slow.next = null
        while (cur != null) {
            val nxt = cur.next
            cur.next = prev
            prev = cur
            cur = nxt
        }
        var first: ListNode? = head
        var second = prev
        while (second != null) {
            val a = first!!.next
            val b = second.next
            first.next = second
            second.next = a
            first = a
            second = b
        }
    }
}
