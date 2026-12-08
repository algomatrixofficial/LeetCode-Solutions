/*
Brute Force

object Solution {
    def middleNode(head: ListNode): ListNode = {
        val nodes = scala.collection.mutable.ArrayBuffer[ListNode]()
        var curr = head
        while (curr != null) {
            nodes += curr
            curr = curr.next
        }
        nodes(nodes.length / 2)
    }
}
*/

/*
Better Approach

object Solution {
    def middleNode(head: ListNode): ListNode = {
        var n = 0
        var curr = head
        while (curr != null) {
            n += 1
            curr = curr.next
        }
        curr = head
        for (_ <- 0 until n / 2) curr = curr.next
        curr
    }
}
*/

object Solution {
    def middleNode(head: ListNode): ListNode = {
        var slow = head
        var fast = head
        while (fast != null && fast.next != null) {
            slow = slow.next
            fast = fast.next.next
        }
        slow
    }
}