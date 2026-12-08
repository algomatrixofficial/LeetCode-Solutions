/*
Brute Force

class Solution {
    fun rotateRight(head: ListNode?, k: Int): ListNode? {
        if (head?.next == null) return head
        var first: ListNode = head
        repeat(k) {
            var prev = first
            while (prev.next!!.next != null) prev = prev.next!!
            val last = prev.next!!
            prev.next = null
            last.next = first
            first = last
        }
        return first
    }
}
*/

/*
Better Approach

class Solution {
    fun rotateRight(head: ListNode?, k: Int): ListNode? {
        if (head?.next == null) return head
        var n = 0
        var curr = head
        while (curr != null) {
            n++
            curr = curr.next
        }
        var first: ListNode = head
        repeat(k % n) {
            var prev = first
            while (prev.next!!.next != null) prev = prev.next!!
            val last = prev.next!!
            prev.next = null
            last.next = first
            first = last
        }
        return first
    }
}
*/

class Solution {
    fun rotateRight(head: ListNode?, k: Int): ListNode? {
        if (head?.next == null) return head
        var len = 1
        var tail: ListNode = head
        while (tail.next != null) {
            tail = tail.next!!
            len++
        }
        val steps = k % len
        if (steps == 0) return head
        tail.next = head
        var newTail: ListNode = head
        repeat(len - steps - 1) { newTail = newTail.next!! }
        val newHead = newTail.next
        newTail.next = null
        return newHead
    }
}