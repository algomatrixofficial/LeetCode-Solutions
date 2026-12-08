/*
Brute Force

class Solution {
    fun copyRandomList(node: Node?): Node? {
        if (node == null) return null
        val copyHead = Node(node.`val`)
        var tail = copyHead
        var curr = node.next
        while (curr != null) {
            tail.next = Node(curr.`val`)
            tail = tail.next!!
            curr = curr.next
        }
        curr = node
        var copy: Node? = copyHead
        while (curr != null) {
            if (curr.random != null) {
                var index = 0
                var walker = node
                while (walker !== curr.random) {
                    walker = walker!!.next
                    index++
                }
                var target = copyHead
                repeat(index) { target = target.next!! }
                copy!!.random = target
            }
            curr = curr.next
            copy = copy!!.next
        }
        return copyHead
    }
}
*/

/*
Better Approach

class Solution {
    fun copyRandomList(node: Node?): Node? {
        val map = HashMap<Node?, Node?>()
        map[null] = null
        var curr = node
        while (curr != null) {
            map[curr] = Node(curr.`val`)
            curr = curr.next
        }
        curr = node
        while (curr != null) {
            map[curr]!!.next = map[curr.next]
            map[curr]!!.random = map[curr.random]
            curr = curr.next
        }
        return map[node]
    }
}
*/

class Solution {
    fun copyRandomList(node: Node?): Node? {
        if (node == null) return null
        var curr: Node? = node
        while (curr != null) {
            val copy = Node(curr.`val`)
            copy.next = curr.next
            curr.next = copy
            curr = copy.next
        }
        curr = node
        while (curr != null) {
            if (curr.random != null) curr.next!!.random = curr.random!!.next
            curr = curr.next!!.next
        }
        val copyHead = node.next
        curr = node
        while (curr != null) {
            val copy = curr.next!!
            curr.next = copy.next
            if (copy.next != null) copy.next = copy.next!!.next
            curr = curr.next
        }
        return copyHead
    }
}