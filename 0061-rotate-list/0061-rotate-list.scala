/*
Brute Force

object Solution {
    def rotateRight(head: ListNode, k: Int): ListNode = {
        if (head == null || head.next == null) return head
        var first = head
        for (_ <- 1 to k) {
            var prev = first
            while (prev.next.next != null) prev = prev.next
            val last = prev.next
            prev.next = null
            last.next = first
            first = last
        }
        first
    }
}
*/

/*
Better Approach

object Solution {
    def rotateRight(head: ListNode, k: Int): ListNode = {
        if (head == null || head.next == null) return head
        var n = 0
        var curr = head
        while (curr != null) {
            n += 1
            curr = curr.next
        }
        var first = head
        for (_ <- 1 to k % n) {
            var prev = first
            while (prev.next.next != null) prev = prev.next
            val last = prev.next
            prev.next = null
            last.next = first
            first = last
        }
        first
    }
}
*/

object Solution {
    def rotateRight(head: ListNode, k: Int): ListNode = {
        if (head == null || head.next == null) return head
        var len = 1
        var tail = head
        while (tail.next != null) {
            tail = tail.next
            len += 1
        }
        val steps = k % len
        if (steps == 0) return head
        tail.next = head
        var newTail = head
        for (_ <- 0 until len - steps - 1) newTail = newTail.next
        val newHead = newTail.next
        newTail.next = null
        newHead
    }
}