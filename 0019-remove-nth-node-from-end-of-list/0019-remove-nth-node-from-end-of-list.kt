/*
Brute Force

class Solution {
    fun removeNthFromEnd(head: ListNode?, n: Int): ListNode? {
        var count = 0
        var curr = head
        while (curr != null) {
            count++
            curr = curr.next
        }
        if (count == n) return head!!.next
        curr = head
        repeat(count - n - 1) { curr = curr!!.next }
        curr!!.next = curr!!.next!!.next
        return head
    }
}
*/

/*
Better Approach

class Solution {
    fun removeNthFromEnd(head: ListNode?, n: Int): ListNode? {
        val nodes = ArrayList<ListNode>()
        var curr = head
        while (curr != null) {
            nodes.add(curr)
            curr = curr.next
        }
        val index = nodes.size - n
        if (index == 0) return head!!.next
        nodes[index - 1].next = nodes[index].next
        return head
    }
}
*/

class Solution {
    fun removeNthFromEnd(head: ListNode?, n: Int): ListNode? {
        val dummy = ListNode(0)
        dummy.next = head
        var slow: ListNode = dummy
        var fast: ListNode = dummy
        repeat(n) { fast = fast.next!! }
        while (fast.next != null) {
            slow = slow.next!!
            fast = fast.next!!
        }
        slow.next = slow.next!!.next
        return dummy.next
    }
}
