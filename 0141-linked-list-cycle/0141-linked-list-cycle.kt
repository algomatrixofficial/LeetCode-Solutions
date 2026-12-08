/*
Brute Force

class Solution {
    fun hasCycle(head: ListNode?): Boolean {
        var curr = head
        while (curr != null) {
            var check = head
            while (true) {
                if (curr.next === check) return true
                if (check === curr) break
                check = check!!.next
            }
            curr = curr.next
        }
        return false
    }
}
*/

/*
Better Approach

class Solution {
    fun hasCycle(head: ListNode?): Boolean {
        val visited = java.util.IdentityHashMap<ListNode, Boolean>()
        var curr = head
        while (curr != null) {
            if (visited.containsKey(curr)) return true
            visited[curr] = true
            curr = curr.next
        }
        return false
    }
}
*/

class Solution {
    fun hasCycle(head: ListNode?): Boolean {
        var slow = head
        var fast = head
        while (fast?.next != null) {
            slow = slow!!.next
            fast = fast.next!!.next
            if (slow === fast) return true
        }
        return false
    }
}