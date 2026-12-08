/*
Brute Force

object Solution {
    def oddEvenList(head: ListNode): ListNode = {
        if (head == null) return head
        val values = scala.collection.mutable.ArrayBuffer[Int]()
        var curr = head
        while (curr != null && curr.next != null) {
            values += curr.x
            curr = curr.next.next
        }
        if (curr != null) values += curr.x
        curr = head.next
        while (curr != null && curr.next != null) {
            values += curr.x
            curr = curr.next.next
        }
        if (curr != null) values += curr.x
        curr = head
        var i = 0
        while (curr != null) {
            curr.x = values(i)
            i += 1
            curr = curr.next
        }
        head
    }
}
*/

/*
Better Approach

object Solution {
    def oddEvenList(head: ListNode): ListNode = {
        if (head == null) return head
        val odds = scala.collection.mutable.ArrayBuffer[ListNode]()
        val evens = scala.collection.mutable.ArrayBuffer[ListNode]()
        var curr = head
        var index = 1
        while (curr != null) {
            if (index % 2 == 1) odds += curr else evens += curr
            curr = curr.next
            index += 1
        }
        val nodes = odds ++ evens
        for (i <- 0 until nodes.length - 1) nodes(i).next = nodes(i + 1)
        nodes.last.next = null
        nodes(0)
    }
}
*/

object Solution {
    def oddEvenList(head: ListNode): ListNode = {
        if (head == null || head.next == null) return head
        var odd = head
        var even = head.next
        val evenHead = even
        while (even != null && even.next != null) {
            odd.next = even.next
            odd = odd.next
            even.next = odd.next
            even = even.next
        }
        odd.next = evenHead
        head
    }
}