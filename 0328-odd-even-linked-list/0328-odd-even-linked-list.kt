/*
Brute Force

class Solution {
    fun oddEvenList(head: ListNode?): ListNode? {
        if (head == null) return head
        val values = ArrayList<Int>()
        var curr = head
        while (curr?.next != null) {
            values.add(curr.`val`)
            curr = curr.next!!.next
        }
        if (curr != null) values.add(curr.`val`)
        curr = head.next
        while (curr?.next != null) {
            values.add(curr.`val`)
            curr = curr.next!!.next
        }
        if (curr != null) values.add(curr.`val`)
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

/*
Better Approach

class Solution {
    fun oddEvenList(head: ListNode?): ListNode? {
        if (head == null) return head
        val odds = ArrayList<ListNode>()
        val evens = ArrayList<ListNode>()
        var curr = head
        var index = 1
        while (curr != null) {
            if (index % 2 == 1) odds.add(curr) else evens.add(curr)
            curr = curr.next
            index++
        }
        val nodes = odds + evens
        for (i in 0 until nodes.size - 1) nodes[i].next = nodes[i + 1]
        nodes[nodes.size - 1].next = null
        return nodes[0]
    }
}
*/

class Solution {
    fun oddEvenList(head: ListNode?): ListNode? {
        if (head?.next == null) return head
        var odd: ListNode = head
        var even = head.next
        val evenHead = even
        while (even?.next != null) {
            odd.next = even.next
            odd = odd.next!!
            even.next = odd.next
            even = even.next
        }
        odd.next = evenHead
        return head
    }
}