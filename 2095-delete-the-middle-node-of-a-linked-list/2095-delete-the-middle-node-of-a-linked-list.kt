/*
Brute Force

class Solution {
    fun deleteMiddle(head: ListNode?): ListNode? {
        if (head?.next == null) return null
        val nodes = ArrayList<ListNode>()
        var curr = head
        while (curr != null) {
            nodes.add(curr)
            curr = curr.next
        }
        val mid = nodes.size / 2
        nodes[mid - 1].next = nodes[mid].next
        return head
    }
}
*/

/*
Better Approach

class Solution {
    fun deleteMiddle(head: ListNode?): ListNode? {
        if (head?.next == null) return null
        var n = 0
        var curr = head
        while (curr != null) {
            n++
            curr = curr.next
        }
        var node: ListNode = head
        repeat(n / 2 - 1) { node = node.next!! }
        node.next = node.next?.next
        return head
    }
}
*/

class Solution {
    fun deleteMiddle(head: ListNode?): ListNode? {
        if (head?.next == null) return null
        var slow: ListNode = head
        var fast = head.next?.next
        while (fast?.next != null) {
            slow = slow.next!!
            fast = fast.next?.next
        }
        slow.next = slow.next?.next
        return head
    }
}