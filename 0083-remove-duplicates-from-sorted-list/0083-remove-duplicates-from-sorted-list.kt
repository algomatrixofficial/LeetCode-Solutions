/*
Brute Force

class Solution {
    fun deleteDuplicates(head: ListNode?): ListNode? {
        if (head == null) return null
        val vals = arrayListOf(head.`val`)
        var curr = head.next
        while (curr != null) {
            if (curr.`val` != vals.last()) vals.add(curr.`val`)
            curr = curr.next
        }
        val dummy = ListNode(0)
        var tail = dummy
        for (value in vals) {
            tail.next = ListNode(value)
            tail = tail.next!!
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    fun deleteDuplicates(head: ListNode?): ListNode? {
        if (head?.next == null) return head
        head.next = deleteDuplicates(head.next)
        if (head.`val` == head.next!!.`val`) head.next = head.next!!.next
        return head
    }
}
*/

class Solution {
    fun deleteDuplicates(head: ListNode?): ListNode? {
        var curr = head
        while (curr?.next != null) {
            if (curr.`val` == curr.next!!.`val`) curr.next = curr.next!!.next
            else curr = curr.next
        }
        return head
    }
}