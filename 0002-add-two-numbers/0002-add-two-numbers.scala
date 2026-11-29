/*
Brute Force

object Solution {
    def addTwoNumbers(l1: ListNode, l2: ListNode): ListNode = {
        val a = scala.collection.mutable.ArrayBuffer[Int]()
        val b = scala.collection.mutable.ArrayBuffer[Int]()
        var p = l1
        while (p != null) { a += p.x; p = p.next }
        p = l2
        while (p != null) { b += p.x; p = p.next }
        val sum = scala.collection.mutable.ArrayBuffer[Int]()
        var carry = 0
        for (i <- 0 until math.max(a.length, b.length)) {
            val s = carry + (if (i < a.length) a(i) else 0) + (if (i < b.length) b(i) else 0)
            sum += s % 10
            carry = s / 10
        }
        if (carry > 0) sum += carry
        val dummy = new ListNode(0)
        var cur = dummy
        for (d <- sum) {
            cur.next = new ListNode(d)
            cur = cur.next
        }
        dummy.next
    }
}
*/

/*
Better Approach

object Solution {
    def addTwoNumbers(l1: ListNode, l2: ListNode): ListNode = add(l1, l2, 0)

    def add(a: ListNode, b: ListNode, carry: Int): ListNode = {
        if (a == null && b == null && carry == 0) return null
        val s = carry + (if (a != null) a.x else 0) + (if (b != null) b.x else 0)
        val node = new ListNode(s % 10)
        node.next = add(if (a != null) a.next else null, if (b != null) b.next else null, s / 10)
        node
    }
}
*/

object Solution {
    def addTwoNumbers(l1: ListNode, l2: ListNode): ListNode = {
        val dummy = new ListNode(0)
        var cur = dummy
        var p = l1
        var q = l2
        var carry = 0
        while (p != null || q != null || carry != 0) {
            var s = carry
            if (p != null) {
                s += p.x
                p = p.next
            }
            if (q != null) {
                s += q.x
                q = q.next
            }
            cur.next = new ListNode(s % 10)
            cur = cur.next
            carry = s / 10
        }
        dummy.next
    }
}
