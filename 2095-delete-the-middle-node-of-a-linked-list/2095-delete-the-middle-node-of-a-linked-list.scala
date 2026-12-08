/*
Brute Force

object Solution {
    def deleteMiddle(head: ListNode): ListNode = {
        if (head.next == null) return null
        val nodes = scala.collection.mutable.ArrayBuffer[ListNode]()
        var curr = head
        while (curr != null) {
            nodes += curr
            curr = curr.next
        }
        val mid = nodes.length / 2
        nodes(mid - 1).next = nodes(mid).next
        head
    }
}
*/

/*
Better Approach

object Solution {
    def deleteMiddle(head: ListNode): ListNode = {
        if (head.next == null) return null
        var n = 0
        var curr = head
        while (curr != null) {
            n += 1
            curr = curr.next
        }
        curr = head
        for (_ <- 0 until n / 2 - 1) curr = curr.next
        curr.next = curr.next.next
        head
    }
}
*/

object Solution {
    def deleteMiddle(head: ListNode): ListNode = {
        if (head.next == null) return null
        var slow = head
        var fast = head.next.next
        while (fast != null && fast.next != null) {
            slow = slow.next
            fast = fast.next.next
        }
        slow.next = slow.next.next
        head
    }
}