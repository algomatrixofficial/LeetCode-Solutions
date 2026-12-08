/*
Brute Force

class Solution {
    fun detectCycle(head: ListNode?): ListNode? {
        var curr = head
        while (curr != null) {
            var check = head
            while (true) {
                if (curr.next === check) return check
                if (check === curr) break
                check = check!!.next
            }
            curr = curr.next
        }
        return null
    }
}
*/

/*
Better Approach

class Solution {
    fun detectCycle(head: ListNode?): ListNode? {
        val visited = java.util.IdentityHashMap<ListNode, Boolean>()
        var curr = head
        while (curr != null) {
            if (visited.containsKey(curr)) return curr
            visited[curr] = true
            curr = curr.next
        }
        return null
    }
}
*/

class Solution {
    fun detectCycle(head: ListNode?): ListNode? {
        var slow = head
        var fast = head
        while (fast?.next != null) {
            slow = slow!!.next
            fast = fast.next!!.next
            if (slow === fast) {
                slow = head
                while (slow !== fast) {
                    slow = slow!!.next
                    fast = fast!!.next
                }
                return slow
            }
        }
        return null
    }
}