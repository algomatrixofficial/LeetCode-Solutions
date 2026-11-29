/*
Brute Force

object Solution {
    def reorderList(head: ListNode): Unit = {
        var cur = head
        while (cur != null && cur.next != null && cur.next.next != null) {
            var prev = cur
            while (prev.next.next != null) prev = prev.next
            val last = prev.next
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

object Solution {
    def reorderList(head: ListNode): Unit = {
        val nodes = scala.collection.mutable.ArrayBuffer[ListNode]()
        var p = head
        while (p != null) { nodes += p; p = p.next }
        var i = 0
        var j = nodes.length - 1
        var stop = false
        while (i < j && !stop) {
            nodes(i).next = nodes(j)
            i += 1
            if (i == j) stop = true
            else {
                nodes(j).next = nodes(i)
                j -= 1
            }
        }
        nodes(i).next = null
    }
}
*/

object Solution {
    def reorderList(head: ListNode): Unit = {
        var slow = head
        var fast = head
        while (fast.next != null && fast.next.next != null) {
            slow = slow.next
            fast = fast.next.next
        }
        var prev: ListNode = null
        var cur = slow.next
        slow.next = null
        while (cur != null) {
            val nxt = cur.next
            cur.next = prev
            prev = cur
            cur = nxt
        }
        var first = head
        var second = prev
        while (second != null) {
            val a = first.next
            val b = second.next
            first.next = second
            second.next = a
            first = a
            second = b
        }
    }
}
