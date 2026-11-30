/*
Brute Force

class Solution {
    fun isPalindrome(head: ListNode?): Boolean {
        val v = mutableListOf<Int>()
        var p = head
        while (p != null) {
            v.add(p.`val`)
            p = p.next
        }
        return v == v.reversed()
    }
}
*/

/*
Better Approach

class Solution {
    fun isPalindrome(head: ListNode?): Boolean {
        val st = ArrayDeque<Int>()
        var p = head
        while (p != null) {
            st.addLast(p.`val`)
            p = p.next
        }
        p = head
        while (p != null) {
            if (p.`val` != st.removeLast()) return false
            p = p.next
        }
        return true
    }
}
*/

class Solution {
    fun isPalindrome(head: ListNode?): Boolean {
        var slow = head
        var fast = head
        while (fast?.next != null) {
            slow = slow!!.next
            fast = fast!!.next!!.next
        }
        var prev: ListNode? = null
        while (slow != null) {
            val nxt = slow.next
            slow.next = prev
            prev = slow
            slow = nxt
        }
        var a = head
        var b = prev
        while (b != null) {
            if (a!!.`val` != b.`val`) return false
            a = a.next
            b = b.next
        }
        return true
    }
}
