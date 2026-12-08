/*
Brute Force

type MyLinkedList struct {
    arr []int
}

func Constructor() MyLinkedList {
    return MyLinkedList{arr: []int{}}
}

func (this *MyLinkedList) Get(index int) int {
    if index >= len(this.arr) {
        return -1
    }
    return this.arr[index]
}

func (this *MyLinkedList) AddAtHead(val int) {
    this.AddAtIndex(0, val)
}

func (this *MyLinkedList) AddAtTail(val int) {
    this.AddAtIndex(len(this.arr), val)
}

func (this *MyLinkedList) AddAtIndex(index int, val int) {
    if index > len(this.arr) {
        return
    }
    this.arr = append(this.arr, 0)
    copy(this.arr[index+1:], this.arr[index:])
    this.arr[index] = val
}

func (this *MyLinkedList) DeleteAtIndex(index int) {
    if index >= len(this.arr) {
        return
    }
    this.arr = append(this.arr[:index], this.arr[index+1:]...)
}
*/

/*
Better Approach

type Node struct {
    val  int
    next *Node
}

type MyLinkedList struct {
    dummy *Node
    size  int
}

func Constructor() MyLinkedList {
    return MyLinkedList{dummy: &Node{}}
}

func (this *MyLinkedList) Get(index int) int {
    if index >= this.size {
        return -1
    }
    curr := this.dummy.next
    for i := 0; i < index; i++ {
        curr = curr.next
    }
    return curr.val
}

func (this *MyLinkedList) AddAtHead(val int) {
    this.AddAtIndex(0, val)
}

func (this *MyLinkedList) AddAtTail(val int) {
    this.AddAtIndex(this.size, val)
}

func (this *MyLinkedList) AddAtIndex(index int, val int) {
    if index > this.size {
        return
    }
    prev := this.dummy
    for i := 0; i < index; i++ {
        prev = prev.next
    }
    prev.next = &Node{val: val, next: prev.next}
    this.size++
}

func (this *MyLinkedList) DeleteAtIndex(index int) {
    if index >= this.size {
        return
    }
    prev := this.dummy
    for i := 0; i < index; i++ {
        prev = prev.next
    }
    prev.next = prev.next.next
    this.size--
}
*/

type Node struct {
    val        int
    prev, next *Node
}

type MyLinkedList struct {
    head, tail *Node
    size       int
}

func Constructor() MyLinkedList {
    head, tail := &Node{}, &Node{}
    head.next = tail
    tail.prev = head
    return MyLinkedList{head: head, tail: tail}
}

func (this *MyLinkedList) nodeAt(index int) *Node {
    var curr *Node
    if index < this.size-index {
        curr = this.head.next
        for i := 0; i < index; i++ {
            curr = curr.next
        }
    } else {
        curr = this.tail.prev
        for i := 0; i < this.size-1-index; i++ {
            curr = curr.prev
        }
    }
    return curr
}

func (this *MyLinkedList) Get(index int) int {
    if index >= this.size {
        return -1
    }
    return this.nodeAt(index).val
}

func (this *MyLinkedList) AddAtHead(val int) {
    this.AddAtIndex(0, val)
}

func (this *MyLinkedList) AddAtTail(val int) {
    this.AddAtIndex(this.size, val)
}

func (this *MyLinkedList) AddAtIndex(index int, val int) {
    if index > this.size {
        return
    }
    after := this.tail
    if index < this.size {
        after = this.nodeAt(index)
    }
    before := after.prev
    node := &Node{val: val, prev: before, next: after}
    before.next = node
    after.prev = node
    this.size++
}

func (this *MyLinkedList) DeleteAtIndex(index int) {
    if index >= this.size {
        return
    }
    node := this.nodeAt(index)
    node.prev.next = node.next
    node.next.prev = node.prev
    this.size--
}