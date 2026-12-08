/*
Brute Force

class MyLinkedList() {
    private val arr = ArrayList<Int>()

    fun get(index: Int): Int = if (index < arr.size) arr[index] else -1

    fun addAtHead(`val`: Int) = addAtIndex(0, `val`)

    fun addAtTail(`val`: Int) = addAtIndex(arr.size, `val`)

    fun addAtIndex(index: Int, `val`: Int) {
        if (index <= arr.size) arr.add(index, `val`)
    }

    fun deleteAtIndex(index: Int) {
        if (index < arr.size) arr.removeAt(index)
    }
}
*/

/*
Better Approach

class MyLinkedList() {
    private class Node(val value: Int, var next: Node? = null)

    private val dummy = Node(0)
    private var size = 0

    fun get(index: Int): Int {
        if (index >= size) return -1
        var curr = dummy.next!!
        repeat(index) { curr = curr.next!! }
        return curr.value
    }

    fun addAtHead(`val`: Int) = addAtIndex(0, `val`)

    fun addAtTail(`val`: Int) = addAtIndex(size, `val`)

    fun addAtIndex(index: Int, `val`: Int) {
        if (index > size) return
        var prev = dummy
        repeat(index) { prev = prev.next!! }
        prev.next = Node(`val`, prev.next)
        size++
    }

    fun deleteAtIndex(index: Int) {
        if (index >= size) return
        var prev = dummy
        repeat(index) { prev = prev.next!! }
        prev.next = prev.next!!.next
        size--
    }
}
*/

class MyLinkedList() {
    private class Node(val value: Int) {
        var prev: Node? = null
        var next: Node? = null
    }

    private val head = Node(0)
    private val tail = Node(0)
    private var size = 0

    init {
        head.next = tail
        tail.prev = head
    }

    private fun nodeAt(index: Int): Node {
        var curr: Node
        if (index < size - index) {
            curr = head.next!!
            repeat(index) { curr = curr.next!! }
        } else {
            curr = tail.prev!!
            repeat(size - 1 - index) { curr = curr.prev!! }
        }
        return curr
    }

    fun get(index: Int): Int {
        if (index >= size) return -1
        return nodeAt(index).value
    }

    fun addAtHead(`val`: Int) = addAtIndex(0, `val`)

    fun addAtTail(`val`: Int) = addAtIndex(size, `val`)

    fun addAtIndex(index: Int, `val`: Int) {
        if (index > size) return
        val after = if (index == size) tail else nodeAt(index)
        val before = after.prev!!
        val node = Node(`val`)
        node.prev = before
        node.next = after
        before.next = node
        after.prev = node
        size++
    }

    fun deleteAtIndex(index: Int) {
        if (index >= size) return
        val node = nodeAt(index)
        node.prev!!.next = node.next
        node.next!!.prev = node.prev
        size--
    }
}