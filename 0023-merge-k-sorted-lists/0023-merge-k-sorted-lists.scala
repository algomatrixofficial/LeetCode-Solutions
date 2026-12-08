/*
Brute Force

object Solution {
    def mergeKLists(lists: Array[ListNode]): ListNode = {
        val values = scala.collection.mutable.ArrayBuffer[Int]()
        for (head <- lists) {
            var curr = head
            while (curr != null) {
                values += curr.x
                curr = curr.next
            }
        }
        val dummy = new ListNode(0)
        var tail = dummy
        for (value <- values.sorted) {
            tail.next = new ListNode(value)
            tail = tail.next
        }
        dummy.next
    }
}
*/

/*
Better Approach

object Solution {
    def mergeKLists(lists: Array[ListNode]): ListNode = {
        var result: ListNode = null
        for (head <- lists) result = mergeTwo(result, head)
        result
    }

    def mergeTwo(a: ListNode, b: ListNode): ListNode = {
        var first = a
        var second = b
        val dummy = new ListNode(0)
        var tail = dummy
        while (first != null && second != null) {
            if (first.x <= second.x) {
                tail.next = first
                first = first.next
            } else {
                tail.next = second
                second = second.next
            }
            tail = tail.next
        }
        tail.next = if (first != null) first else second
        dummy.next
    }
}
*/

object Solution {
    def mergeKLists(lists: Array[ListNode]): ListNode = {
        implicit val order: Ordering[ListNode] = Ordering.by((node: ListNode) => -node.x)
        val heap = scala.collection.mutable.PriorityQueue[ListNode]()
        for (head <- lists if head != null) heap.enqueue(head)
        val dummy = new ListNode(0)
        var tail = dummy
        while (heap.nonEmpty) {
            val smallest = heap.dequeue()
            tail.next = smallest
            tail = smallest
            if (smallest.next != null) heap.enqueue(smallest.next)
        }
        dummy.next
    }
}