/*
Brute Force

object Solution {
    def getIntersectionNode(headA: ListNode, headB: ListNode): ListNode = {
        val seen = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap[ListNode, java.lang.Boolean]())
        var a = headA
        while (a != null) {
            seen.add(a)
            a = a.next
        }
        var b = headB
        while (b != null) {
            if (seen.contains(b)) return b
            b = b.next
        }
        null
    }
}
*/

/*
Better Approach

object Solution {
    def getIntersectionNode(headA: ListNode, headB: ListNode): ListNode = {
        var lenA = length(headA)
        var lenB = length(headB)
        var a = headA
        var b = headB
        while (lenA > lenB) { a = a.next; lenA -= 1 }
        while (lenB > lenA) { b = b.next; lenB -= 1 }
        while (a ne b) {
            a = a.next
            b = b.next
        }
        a
    }

    def length(head: ListNode): Int = {
        var count = 0
        var node = head
        while (node != null) {
            count += 1
            node = node.next
        }
        count
    }
}
*/

object Solution {
    def getIntersectionNode(headA: ListNode, headB: ListNode): ListNode = {
        var a = headA
        var b = headB
        while (a ne b) {
            a = if (a == null) headB else a.next
            b = if (b == null) headA else b.next
        }
        a
    }
}