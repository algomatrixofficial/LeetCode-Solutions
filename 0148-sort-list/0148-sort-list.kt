/*
Brute Force

class Solution {
    fun sortList(head: ListNode?): ListNode? {
        val dummy = ListNode(0)
        var curr = head
        while (curr != null) {
            val next = curr.next
            var prev = dummy
            while (prev.next != null && prev.next!!.`val` < curr.`val`) prev = prev.next!!
            curr.next = prev.next
            prev.next = curr
            curr = next
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    fun sortList(head: ListNode?): ListNode? {
        val values = ArrayList<Int>()
        var curr = head
        while (curr != null) {
            values.add(curr.`val`)
            curr = curr.next
        }
        values.sort()
        curr = head
        var i = 0
        while (curr != null) {
            curr.`val` = values[i++]
            curr = curr.next
        }
        return head
    }
}
*/

class Solution {
    fun sortList(head: ListNode?): ListNode? {
        if (head?.next == null) return head
        val middle = findMiddle(head)
        var right = middle.next
        middle.next = null
        val left = sortList(head)
        right = sortList(right)
        return merge(left, right)
    }

    private fun findMiddle(head: ListNode): ListNode {
        var slow = head
        var fast = head.next
        while (fast?.next != null) {
            slow = slow.next!!
            fast = fast.next!!.next
        }
        return slow
    }

    private fun merge(a: ListNode?, b: ListNode?): ListNode? {
        var left = a
        var right = b
        val dummy = ListNode(0)
        var tail = dummy
        while (left != null && right != null) {
            if (left.`val` <= right.`val`) {
                tail.next = left
                left = left.next
            } else {
                tail.next = right
                right = right.next
            }
            tail = tail.next!!
        }
        tail.next = left ?: right
        return dummy.next
    }
}