/*
Brute Force

object Solution {
    def removeElements(head: ListNode, `val`: Int): ListNode = {
        val v = scala.collection.mutable.ArrayBuffer[Int]()
        var p = head
        while (p != null) {
            if (p.x != `val`) v += p.x
            p = p.next
        }
        val dummy = new ListNode(0)
        var cur = dummy
        for (x <- v) {
            cur.next = new ListNode(x)
            cur = cur.next
        }
        dummy.next
    }
}
*/

/*
Better Approach

object Solution {
    def removeElements(head: ListNode, `val`: Int): ListNode = {
        if (head == null) return null
        head.next = removeElements(head.next, `val`)
        if (head.x == `val`) head.next else head
    }
}
*/

object Solution {
    def removeElements(head: ListNode, `val`: Int): ListNode = {
        val dummy = new ListNode(0, head)
        var cur = dummy
        while (cur.next != null) {
            if (cur.next.x == `val`) cur.next = cur.next.next
            else cur = cur.next
        }
        dummy.next
    }
}
