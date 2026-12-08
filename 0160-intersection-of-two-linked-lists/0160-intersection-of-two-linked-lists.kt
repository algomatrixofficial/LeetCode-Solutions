/*
Brute Force

class Solution {
    fun getIntersectionNode(headA: ListNode?, headB: ListNode?): ListNode? {
        val seen = java.util.IdentityHashMap<ListNode, Boolean>()
        var a = headA
        while (a != null) {
            seen[a] = true
            a = a.next
        }
        var b = headB
        while (b != null) {
            if (seen.containsKey(b)) return b
            b = b.next
        }
        return null
    }
}
*/

/*
Better Approach

class Solution {
    fun getIntersectionNode(headA: ListNode?, headB: ListNode?): ListNode? {
        var lenA = length(headA)
        var lenB = length(headB)
        var a = headA
        var b = headB
        while (lenA > lenB) { a = a!!.next; lenA-- }
        while (lenB > lenA) { b = b!!.next; lenB-- }
        while (a !== b) {
            a = a!!.next
            b = b!!.next
        }
        return a
    }

    private fun length(head: ListNode?): Int {
        var count = 0
        var node = head
        while (node != null) {
            count++
            node = node.next
        }
        return count
    }
}
*/

class Solution {
    fun getIntersectionNode(headA: ListNode?, headB: ListNode?): ListNode? {
        var a = headA
        var b = headB
        while (a !== b) {
            a = if (a == null) headB else a.next
            b = if (b == null) headA else b.next
        }
        return a
    }
}