/*
Brute Force

class MyLinkedList() {
    private val arr = scala.collection.mutable.ArrayBuffer[Int]()

    def get(index: Int): Int = if (index < arr.length) arr(index) else -1

    def addAtHead(`val`: Int): Unit = addAtIndex(0, `val`)

    def addAtTail(`val`: Int): Unit = addAtIndex(arr.length, `val`)

    def addAtIndex(index: Int, `val`: Int): Unit = {
        if (index <= arr.length) arr.insert(index, `val`)
    }

    def deleteAtIndex(index: Int): Unit = {
        if (index < arr.length) arr.remove(index)
    }
}
*/

/*
Better Approach

class MyLinkedList() {
    private class Node(val value: Int, var next: Node)

    private val dummy = new Node(0, null)
    private var size = 0

    def get(index: Int): Int = {
        if (index >= size) return -1
        var curr = dummy.next
        for (_ <- 0 until index) curr = curr.next
        curr.value
    }

    def addAtHead(`val`: Int): Unit = addAtIndex(0, `val`)

    def addAtTail(`val`: Int): Unit = addAtIndex(size, `val`)

    def addAtIndex(index: Int, `val`: Int): Unit = {
        if (index > size) return
        var prev = dummy
        for (_ <- 0 until index) prev = prev.next
        prev.next = new Node(`val`, prev.next)
        size += 1
    }

    def deleteAtIndex(index: Int): Unit = {
        if (index >= size) return
        var prev = dummy
        for (_ <- 0 until index) prev = prev.next
        prev.next = prev.next.next
        size -= 1
    }
}
*/

class MyLinkedList() {
    private class Node(val value: Int) {
        var prev: Node = null
        var next: Node = null
    }

    private val head = new Node(0)
    private val tail = new Node(0)
    private var size = 0
    head.next = tail
    tail.prev = head

    private def nodeAt(index: Int): Node = {
        var curr: Node = null
        if (index < size - index) {
            curr = head.next
            for (_ <- 0 until index) curr = curr.next
        } else {
            curr = tail.prev
            for (_ <- 0 until size - 1 - index) curr = curr.prev
        }
        curr
    }

    def get(index: Int): Int = {
        if (index >= size) return -1
        nodeAt(index).value
    }

    def addAtHead(`val`: Int): Unit = addAtIndex(0, `val`)

    def addAtTail(`val`: Int): Unit = addAtIndex(size, `val`)

    def addAtIndex(index: Int, `val`: Int): Unit = {
        if (index > size) return
        val after = if (index == size) tail else nodeAt(index)
        val before = after.prev
        val node = new Node(`val`)
        node.prev = before
        node.next = after
        before.next = node
        after.prev = node
        size += 1
    }

    def deleteAtIndex(index: Int): Unit = {
        if (index >= size) return
        val node = nodeAt(index)
        node.prev.next = node.next
        node.next.prev = node.prev
        size -= 1
    }
}