/*
Brute Force

class Solution {
    fun mergeTwoLists(list1: ListNode?, list2: ListNode?): ListNode? {
        val v = mutableListOf<Int>()
        var p = list1
        while (p != null) {
            v.add(p.`val`)
            p = p.next
        }
        p = list2
        while (p != null) {
            v.add(p.`val`)
            p = p.next
        }
        v.sort()
        val dummy = ListNode(0)
        var cur = dummy
        for (x in v) {
            val node = ListNode(x)
            cur.next = node
            cur = node
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    fun mergeTwoLists(list1: ListNode?, list2: ListNode?): ListNode? {
        if (list1 == null) return list2
        if (list2 == null) return list1
        if (list1.`val` <= list2.`val`) {
            list1.next = mergeTwoLists(list1.next, list2)
            return list1
        }
        list2.next = mergeTwoLists(list1, list2.next)
        return list2
    }
}
*/

class Solution {
    fun mergeTwoLists(list1: ListNode?, list2: ListNode?): ListNode? {
        val dummy = ListNode(0)
        var cur = dummy
        var a = list1
        var b = list2
        while (a != null && b != null) {
            if (a.`val` <= b.`val`) {
                cur.next = a
                cur = a
                a = a.next
            } else {
                cur.next = b
                cur = b
                b = b.next
            }
        }
        cur.next = a ?: b
        return dummy.next
    }
}
