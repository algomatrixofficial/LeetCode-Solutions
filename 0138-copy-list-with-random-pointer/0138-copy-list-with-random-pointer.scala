/*
Brute Force

object Solution {
    def copyRandomList(head: Node): Node = {
        if (head == null) return null
        val copyHead = new Node(head.value)
        var tail = copyHead
        var curr = head.next
        while (curr != null) {
            tail.next = new Node(curr.value)
            tail = tail.next
            curr = curr.next
        }
        curr = head
        var copy = copyHead
        while (curr != null) {
            if (curr.random != null) {
                var index = 0
                var walker = head
                while (walker ne curr.random) {
                    walker = walker.next
                    index += 1
                }
                var target = copyHead
                for (_ <- 1 to index) target = target.next
                copy.random = target
            }
            curr = curr.next
            copy = copy.next
        }
        copyHead
    }
}
*/

/*
Better Approach

object Solution {
    def copyRandomList(head: Node): Node = {
        val map = new java.util.IdentityHashMap[Node, Node]()
        var curr = head
        while (curr != null) {
            map.put(curr, new Node(curr.value))
            curr = curr.next
        }
        curr = head
        while (curr != null) {
            map.get(curr).next = map.get(curr.next)
            map.get(curr).random = map.get(curr.random)
            curr = curr.next
        }
        map.get(head)
    }
}
*/

object Solution {
    def copyRandomList(head: Node): Node = {
        if (head == null) return null
        var curr = head
        while (curr != null) {
            val copy = new Node(curr.value)
            copy.next = curr.next
            curr.next = copy
            curr = copy.next
        }
        curr = head
        while (curr != null) {
            if (curr.random != null) curr.next.random = curr.random.next
            curr = curr.next.next
        }
        val copyHead = head.next
        curr = head
        while (curr != null) {
            val copy = curr.next
            curr.next = copy.next
            if (copy.next != null) copy.next = copy.next.next
            curr = curr.next
        }
        copyHead
    }
}