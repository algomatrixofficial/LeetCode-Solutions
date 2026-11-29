/*
Brute Force

class Solution {
    fun addTwoNumbers(l1: ListNode?, l2: ListNode?): ListNode? {
        val a = mutableListOf<Int>()
        val b = mutableListOf<Int>()
        var p = l1
        while (p != null) {
            a.add(p.`val`)
            p = p.next
        }
        p = l2
        while (p != null) {
            b.add(p.`val`)
            p = p.next
        }
        val sum = mutableListOf<Int>()
        var carry = 0
        for (i in 0 until maxOf(a.size, b.size)) {
            val s = carry + a.getOrElse(i) { 0 } + b.getOrElse(i) { 0 }
            sum.add(s % 10)
            carry = s / 10
        }
        if (carry > 0) sum.add(carry)
        val dummy = ListNode(0)
        var cur = dummy
        for (d in sum) {
            cur.next = ListNode(d)
            cur = cur.next!!
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    fun addTwoNumbers(l1: ListNode?, l2: ListNode?): ListNode? = add(l1, l2, 0)

    fun add(a: ListNode?, b: ListNode?, carry: Int): ListNode? {
        if (a == null && b == null && carry == 0) return null
        val s = carry + (a?.`val` ?: 0) + (b?.`val` ?: 0)
        val node = ListNode(s % 10)
        node.next = add(a?.next, b?.next, s / 10)
        return node
    }
}
*/

class Solution {
    fun addTwoNumbers(l1: ListNode?, l2: ListNode?): ListNode? {
        val dummy = ListNode(0)
        var cur = dummy
        var p = l1
        var q = l2
        var carry = 0
        while (p != null || q != null || carry != 0) {
            var s = carry
            if (p != null) {
                s += p.`val`
                p = p.next
            }
            if (q != null) {
                s += q.`val`
                q = q.next
            }
            val node = ListNode(s % 10)
            cur.next = node
            cur = node
            carry = s / 10
        }
        return dummy.next
    }
}
