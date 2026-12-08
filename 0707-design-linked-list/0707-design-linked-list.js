/*
Brute Force

class MyLinkedList {
    constructor() {
        this.arr = [];
    }

    get(index) {
        return index < this.arr.length ? this.arr[index] : -1;
    }

    addAtHead(val) {
        this.addAtIndex(0, val);
    }

    addAtTail(val) {
        this.addAtIndex(this.arr.length, val);
    }

    addAtIndex(index, val) {
        if (index <= this.arr.length) this.arr.splice(index, 0, val);
    }

    deleteAtIndex(index) {
        if (index < this.arr.length) this.arr.splice(index, 1);
    }
}
*/

/*
Better Approach

class MyLinkedList {
    constructor() {
        this.dummy = { val: 0, next: null };
        this.size = 0;
    }

    get(index) {
        if (index >= this.size) return -1;
        let curr = this.dummy.next;
        for (let i = 0; i < index; i++) curr = curr.next;
        return curr.val;
    }

    addAtHead(val) {
        this.addAtIndex(0, val);
    }

    addAtTail(val) {
        this.addAtIndex(this.size, val);
    }

    addAtIndex(index, val) {
        if (index > this.size) return;
        let prev = this.dummy;
        for (let i = 0; i < index; i++) prev = prev.next;
        prev.next = { val, next: prev.next };
        this.size++;
    }

    deleteAtIndex(index) {
        if (index >= this.size) return;
        let prev = this.dummy;
        for (let i = 0; i < index; i++) prev = prev.next;
        prev.next = prev.next.next;
        this.size--;
    }
}
*/

class MyLinkedList {
    constructor() {
        this.head = { val: 0, prev: null, next: null };
        this.tail = { val: 0, prev: null, next: null };
        this.head.next = this.tail;
        this.tail.prev = this.head;
        this.size = 0;
    }

    nodeAt(index) {
        let curr;
        if (index < this.size - index) {
            curr = this.head.next;
            for (let i = 0; i < index; i++) curr = curr.next;
        } else {
            curr = this.tail.prev;
            for (let i = 0; i < this.size - 1 - index; i++) curr = curr.prev;
        }
        return curr;
    }

    get(index) {
        if (index >= this.size) return -1;
        return this.nodeAt(index).val;
    }

    addAtHead(val) {
        this.addAtIndex(0, val);
    }

    addAtTail(val) {
        this.addAtIndex(this.size, val);
    }

    addAtIndex(index, val) {
        if (index > this.size) return;
        const after = index === this.size ? this.tail : this.nodeAt(index);
        const before = after.prev;
        const node = { val, prev: before, next: after };
        before.next = node;
        after.prev = node;
        this.size++;
    }

    deleteAtIndex(index) {
        if (index >= this.size) return;
        const node = this.nodeAt(index);
        node.prev.next = node.next;
        node.next.prev = node.prev;
        this.size--;
    }
}