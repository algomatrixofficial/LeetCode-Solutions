"""
Brute Force

class MyLinkedList:
    def __init__(self):
        self.arr = []

    def get(self, index: int) -> int:
        return self.arr[index] if index < len(self.arr) else -1

    def addAtHead(self, val: int) -> None:
        self.addAtIndex(0, val)

    def addAtTail(self, val: int) -> None:
        self.addAtIndex(len(self.arr), val)

    def addAtIndex(self, index: int, val: int) -> None:
        if index <= len(self.arr):
            self.arr.insert(index, val)

    def deleteAtIndex(self, index: int) -> None:
        if index < len(self.arr):
            self.arr.pop(index)
"""

"""
Better Approach

class Node:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next


class MyLinkedList:
    def __init__(self):
        self.dummy = Node()
        self.size = 0

    def get(self, index: int) -> int:
        if index >= self.size:
            return -1
        curr = self.dummy.next
        for _ in range(index):
            curr = curr.next
        return curr.val

    def addAtHead(self, val: int) -> None:
        self.addAtIndex(0, val)

    def addAtTail(self, val: int) -> None:
        self.addAtIndex(self.size, val)

    def addAtIndex(self, index: int, val: int) -> None:
        if index > self.size:
            return
        prev = self.dummy
        for _ in range(index):
            prev = prev.next
        prev.next = Node(val, prev.next)
        self.size += 1

    def deleteAtIndex(self, index: int) -> None:
        if index >= self.size:
            return
        prev = self.dummy
        for _ in range(index):
            prev = prev.next
        prev.next = prev.next.next
        self.size -= 1
"""

class Node:
    def __init__(self, val=0):
        self.val = val
        self.prev = None
        self.next = None


class MyLinkedList:
    def __init__(self):
        self.head, self.tail = Node(), Node()
        self.head.next, self.tail.prev = self.tail, self.head
        self.size = 0

    def nodeAt(self, index):
        if index < self.size - index:
            curr = self.head.next
            for _ in range(index):
                curr = curr.next
        else:
            curr = self.tail.prev
            for _ in range(self.size - 1 - index):
                curr = curr.prev
        return curr

    def get(self, index: int) -> int:
        if index >= self.size:
            return -1
        return self.nodeAt(index).val

    def addAtHead(self, val: int) -> None:
        self.addAtIndex(0, val)

    def addAtTail(self, val: int) -> None:
        self.addAtIndex(self.size, val)

    def addAtIndex(self, index: int, val: int) -> None:
        if index > self.size:
            return
        after = self.tail if index == self.size else self.nodeAt(index)
        before = after.prev
        node = Node(val)
        node.prev, node.next = before, after
        before.next = after.prev = node
        self.size += 1

    def deleteAtIndex(self, index: int) -> None:
        if index >= self.size:
            return
        node = self.nodeAt(index)
        node.prev.next = node.next
        node.next.prev = node.prev
        self.size -= 1