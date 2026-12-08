/*
Brute Force

object Solution {
    def sortList(head: ListNode): ListNode = {
        val dummy = new ListNode(0)
        var curr = head
        while (curr != null) {
            val next = curr.next
            var prev = dummy
            while (prev.next != null && prev.next.x < curr.x) prev = prev.next
            curr.next = prev.next
            prev.next = curr
            curr = next
        }
        dummy.next
    }
}
*/

/*
Better Approach

object Solution {
    def sortList(head: ListNode): ListNode = {
        val values = scala.collection.mutable.ArrayBuffer[Int]()
        var curr = head
        while (curr != null) {
            values += curr.x
            curr = curr.next
        }
        val sorted = values.sorted
        curr = head
        var i = 0
        while (curr != null) {
            curr.x = sorted(i)
            i += 1
            curr = curr.next
        }
        head
    }
}
*/

object Solution {
    def sortList(head: ListNode): ListNode = {
        if (head == null || head.next == null) return head
        val middle = findMiddle(head)
        var right = middle.next
        middle.next = null
        val left = sortList(head)
        right = sortList(right)
        merge(left, right)
    }

    def findMiddle(head: ListNode): ListNode = {
        var slow = head
        var fast = head.next
        while (fast != null && fast.next != null) {
            slow = slow.next
            fast = fast.next.next
        }
        slow
    }

    def merge(a: ListNode, b: ListNode): ListNode = {
        var left = a
        var right = b
        val dummy = new ListNode(0)
        var tail = dummy
        while (left != null && right != null) {
            if (left.x <= right.x) {
                tail.next = left
                left = left.next
            } else {
                tail.next = right
                right = right.next
            }
            tail = tail.next
        }
        tail.next = if (left != null) left else right
        dummy.next
    }
}