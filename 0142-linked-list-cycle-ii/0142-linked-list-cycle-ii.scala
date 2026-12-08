/*
Brute Force

object Solution {
    def detectCycle(head: ListNode): ListNode = {
        var curr = head
        while (curr != null) {
            var check = head
            var done = false
            while (!done) {
                if (curr.next eq check) return check
                if (check eq curr) done = true
                else check = check.next
            }
            curr = curr.next
        }
        null
    }
}
*/

/*
Better Approach

object Solution {
    def detectCycle(head: ListNode): ListNode = {
        val visited = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap[ListNode, java.lang.Boolean]())
        var curr = head
        while (curr != null) {
            if (!visited.add(curr)) return curr
            curr = curr.next
        }
        null
    }
}
*/

object Solution {
    def detectCycle(head: ListNode): ListNode = {
        var slow = head
        var fast = head
        while (fast != null && fast.next != null) {
            slow = slow.next
            fast = fast.next.next
            if (slow eq fast) {
                slow = head
                while (slow ne fast) {
                    slow = slow.next
                    fast = fast.next
                }
                return slow
            }
        }
        null
    }
}