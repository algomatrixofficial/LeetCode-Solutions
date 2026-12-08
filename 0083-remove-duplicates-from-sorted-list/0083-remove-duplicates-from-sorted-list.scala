/*
Brute Force

object Solution {
    def deleteDuplicates(head: ListNode): ListNode = {
        if (head == null) return null
        val vals = scala.collection.mutable.ArrayBuffer(head.x)
        var curr = head.next
        while (curr != null) {
            if (curr.x != vals.last) vals += curr.x
            curr = curr.next
        }
        val dummy = new ListNode(0)
        var tail = dummy
        for (value <- vals) {
            tail.next = new ListNode(value)
            tail = tail.next
        }
        dummy.next
    }
}
*/

/*
Better Approach

object Solution {
    def deleteDuplicates(head: ListNode): ListNode = {
        if (head == null || head.next == null) return head
        head.next = deleteDuplicates(head.next)
        if (head.x == head.next.x) head.next = head.next.next
        head
    }
}
*/

object Solution {
    def deleteDuplicates(head: ListNode): ListNode = {
        var curr = head
        while (curr != null && curr.next != null) {
            if (curr.x == curr.next.x) curr.next = curr.next.next
            else curr = curr.next
        }
        head
    }
}