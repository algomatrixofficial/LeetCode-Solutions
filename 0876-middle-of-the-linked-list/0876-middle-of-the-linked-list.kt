/*
Brute Force

class Solution {
    fun middleNode(head: ListNode?): ListNode? {
        val nodes = ArrayList<ListNode>()
        var curr = head
        while (curr != null) {
            nodes.add(curr)
            curr = curr.next
        }
        return nodes[nodes.size / 2]
    }
}
*/

/*
Better Approach

class Solution {
    fun middleNode(head: ListNode?): ListNode? {
        var n = 0
        var curr = head
        while (curr != null) {
            n++
            curr = curr.next
        }
        curr = head
        repeat(n / 2) { curr = curr?.next }
        return curr
    }
}
*/

class Solution {
    fun middleNode(head: ListNode?): ListNode? {
        var slow = head
        var fast = head
        while (fast?.next != null) {
            slow = slow?.next
            fast = fast.next?.next
        }
        return slow
    }
}