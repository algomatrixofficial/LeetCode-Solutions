/*
Brute Force

class MyLinkedList {
    private var arr: [Int] = []

    init() {}

    func get(_ index: Int) -> Int {
        return index < arr.count ? arr[index] : -1
    }

    func addAtHead(_ val: Int) { addAtIndex(0, val) }

    func addAtTail(_ val: Int) { addAtIndex(arr.count, val) }

    func addAtIndex(_ index: Int, _ val: Int) {
        if index <= arr.count { arr.insert(val, at: index) }
    }

    func deleteAtIndex(_ index: Int) {
        if index < arr.count { arr.remove(at: index) }
    }
}
*/

/*
Better Approach

class MyLinkedList {
    private class Node {
        var val: Int
        var next: Node?
        init(_ val: Int, _ next: Node? = nil) {
            self.val = val
            self.next = next
        }
    }

    private let dummy = Node(0)
    private var size = 0

    init() {}

    func get(_ index: Int) -> Int {
        if index >= size { return -1 }
        var curr = dummy.next!
        for _ in 0..<index { curr = curr.next! }
        return curr.val
    }

    func addAtHead(_ val: Int) { addAtIndex(0, val) }

    func addAtTail(_ val: Int) { addAtIndex(size, val) }

    func addAtIndex(_ index: Int, _ val: Int) {
        if index > size { return }
        var prev = dummy
        for _ in 0..<index { prev = prev.next! }
        prev.next = Node(val, prev.next)
        size += 1
    }

    func deleteAtIndex(_ index: Int) {
        if index >= size { return }
        var prev = dummy
        for _ in 0..<index { prev = prev.next! }
        prev.next = prev.next?.next
        size -= 1
    }
}
*/

class MyLinkedList {
    private class Node {
        var val: Int
        var prev: Node?
        var next: Node?
        init(_ val: Int) { self.val = val }
    }

    private let head = Node(0)
    private let tail = Node(0)
    private var size = 0

    init() {
        head.next = tail
        tail.prev = head
    }

    private func nodeAt(_ index: Int) -> Node {
        var curr: Node
        if index < size - index {
            curr = head.next!
            for _ in 0..<index { curr = curr.next! }
        } else {
            curr = tail.prev!
            for _ in 0..<(size - 1 - index) { curr = curr.prev! }
        }
        return curr
    }

    func get(_ index: Int) -> Int {
        if index >= size { return -1 }
        return nodeAt(index).val
    }

    func addAtHead(_ val: Int) { addAtIndex(0, val) }

    func addAtTail(_ val: Int) { addAtIndex(size, val) }

    func addAtIndex(_ index: Int, _ val: Int) {
        if index > size { return }
        let after = index == size ? tail : nodeAt(index)
        let before = after.prev!
        let node = Node(val)
        node.prev = before
        node.next = after
        before.next = node
        after.prev = node
        size += 1
    }

    func deleteAtIndex(_ index: Int) {
        if index >= size { return }
        let node = nodeAt(index)
        node.prev!.next = node.next
        node.next!.prev = node.prev
        size -= 1
    }
}