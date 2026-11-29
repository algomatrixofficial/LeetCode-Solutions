/*
Brute Force

object Solution {
    def mergeTwoLists(list1: ListNode, list2: ListNode): ListNode = {
        val v = scala.collection.mutable.ArrayBuffer[Int]()
        var p = list1
        while (p != null) { v += p.x; p = p.next }
        p = list2
        while (p != null) { v += p.x; p = p.next }
        val dummy = new ListNode(0)
        var cur = dummy
        for (x <- v.sorted) {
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
    def mergeTwoLists(list1: ListNode, list2: ListNode): ListNode = {
        if (list1 == null) return list2
        if (list2 == null) return list1
        if (list1.x <= list2.x) {
            list1.next = mergeTwoLists(list1.next, list2)
            list1
        } else {
            list2.next = mergeTwoLists(list1, list2.next)
            list2
        }
    }
}
*/

object Solution {
    def mergeTwoLists(list1: ListNode, list2: ListNode): ListNode = {
        val dummy = new ListNode(0)
        var cur = dummy
        var a = list1
        var b = list2
        while (a != null && b != null) {
            if (a.x <= b.x) {
                cur.next = a
                a = a.next
            } else {
                cur.next = b
                b = b.next
            }
            cur = cur.next
        }
        cur.next = if (a != null) a else b
        dummy.next
    }
}
