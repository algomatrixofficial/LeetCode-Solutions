/*
Brute Force

object Solution {
    def removeNthFromEnd(head: ListNode, n: Int): ListNode = {
        var count = 0
        var curr = head
        while (curr != null) {
            count += 1
            curr = curr.next
        }
        if (count == n) return head.next
        curr = head
        for (_ <- 0 until count - n - 1) curr = curr.next
        curr.next = curr.next.next
        head
    }
}
*/

/*
Better Approach

object Solution {
    def removeNthFromEnd(head: ListNode, n: Int): ListNode = {
        val nodes = scala.collection.mutable.ArrayBuffer[ListNode]()
        var curr = head
        while (curr != null) {
            nodes += curr
            curr = curr.next
        }
        val index = nodes.length - n
        if (index == 0) return head.next
        nodes(index - 1).next = nodes(index).next
        head
    }
}
*/

object Solution {
    def removeNthFromEnd(head: ListNode, n: Int): ListNode = {
        val dummy = new ListNode(0, head)
        var slow = dummy
        var fast = dummy
        for (_ <- 0 until n) fast = fast.next
        while (fast.next != null) {
            slow = slow.next
            fast = fast.next
        }
        slow.next = slow.next.next
        dummy.next
    }
}
