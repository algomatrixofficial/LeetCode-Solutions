/*
Brute Force

object Solution {
    def hasCycle(head: ListNode): Boolean = {
        var curr = head
        while (curr != null) {
            var check = head
            var done = false
            while (!done) {
                if (curr.next eq check) return true
                if (check eq curr) done = true
                else check = check.next
            }
            curr = curr.next
        }
        false
    }
}
*/

/*
Better Approach

object Solution {
    def hasCycle(head: ListNode): Boolean = {
        val visited = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap[ListNode, java.lang.Boolean]())
        var curr = head
        while (curr != null) {
            if (!visited.add(curr)) return true
            curr = curr.next
        }
        false
    }
}
*/

object Solution {
    def hasCycle(head: ListNode): Boolean = {
        var slow = head
        var fast = head
        while (fast != null && fast.next != null) {
            slow = slow.next
            fast = fast.next.next
            if (slow eq fast) return true
        }
        false
    }
}