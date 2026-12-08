/*
Brute Force

class Solution {
    fun mergeKLists(lists: Array<ListNode?>): ListNode? {
        val values = ArrayList<Int>()
        for (head in lists) {
            var curr = head
            while (curr != null) {
                values.add(curr.`val`)
                curr = curr.next
            }
        }
        values.sort()
        val dummy = ListNode(0)
        var tail = dummy
        for (value in values) {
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
    fun mergeKLists(lists: Array<ListNode?>): ListNode? {
        var result: ListNode? = null
        for (head in lists) result = mergeTwo(result, head)
        return result
    }

    private fun mergeTwo(a: ListNode?, b: ListNode?): ListNode? {
        var first = a
        var second = b
        val dummy = ListNode(0)
        var tail = dummy
        while (first != null && second != null) {
            if (first.`val` <= second.`val`) {
                tail.next = first
                first = first.next
            } else {
                tail.next = second
                second = second.next
            }
            tail = tail.next!!
        }
        tail.next = first ?: second
        return dummy.next
    }
}
*/

class Solution {
    fun mergeKLists(lists: Array<ListNode?>): ListNode? {
        val heap = java.util.PriorityQueue<ListNode>(compareBy<ListNode> { it.`val` })
        for (head in lists) if (head != null) heap.add(head)
        val dummy = ListNode(0)
        var tail = dummy
        while (heap.isNotEmpty()) {
            val smallest = heap.poll()
            tail.next = smallest
            tail = smallest
            smallest.next?.let { heap.add(it) }
        }
        return dummy.next
    }
}