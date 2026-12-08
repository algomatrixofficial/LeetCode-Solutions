/*
Brute Force

class MyLinkedList {
    private arr: number[] = [];

    constructor() {}

    get(index: number): number {
        return index < this.arr.length ? this.arr[index] : -1;
    }

    addAtHead(val: number): void {
        this.addAtIndex(0, val);
    }

    addAtTail(val: number): void {
        this.addAtIndex(this.arr.length, val);
    }

    addAtIndex(index: number, val: number): void {
        if (index <= this.arr.length) this.arr.splice(index, 0, val);
    }

    deleteAtIndex(index: number): void {
        if (index < this.arr.length) this.arr.splice(index, 1);
    }
}
*/

/*
Better Approach

class SinglyNode {
    constructor(public val: number = 0, public next: SinglyNode | null = null) {}
}

class MyLinkedList {
    private dummy = new SinglyNode();
    private size = 0;

    constructor() {}

    get(index: number): number {
        if (index >= this.size) return -1;
        let curr = this.dummy.next!;
        for (let i = 0; i < index; i++) curr = curr.next!;
        return curr.val;
    }

    addAtHead(val: number): void {
        this.addAtIndex(0, val);
    }

    addAtTail(val: number): void {
        this.addAtIndex(this.size, val);
    }

    addAtIndex(index: number, val: number): void {
        if (index > this.size) return;
        let prev = this.dummy;
        for (let i = 0; i < index; i++) prev = prev.next!;
        prev.next = new SinglyNode(val, prev.next);
        this.size++;
    }

    deleteAtIndex(index: number): void {
        if (index >= this.size) return;
        let prev = this.dummy;
        for (let i = 0; i < index; i++) prev = prev.next!;
        prev.next = prev.next!.next;
        this.size--;
    }
}
*/

class DoublyNode {
    prev: DoublyNode | null = null;
    next: DoublyNode | null = null;
    constructor(public val: number = 0) {}
}

class MyLinkedList {
    private head = new DoublyNode();
    private tail = new DoublyNode();
    private size = 0;

    constructor() {
        this.head.next = this.tail;
        this.tail.prev = this.head;
    }

    private nodeAt(index: number): DoublyNode {
        let curr: DoublyNode;
        if (index < this.size - index) {
            curr = this.head.next!;
            for (let i = 0; i < index; i++) curr = curr.next!;
        } else {
            curr = this.tail.prev!;
            for (let i = 0; i < this.size - 1 - index; i++) curr = curr.prev!;
        }
        return curr;
    }

    get(index: number): number {
        if (index >= this.size) return -1;
        return this.nodeAt(index).val;
    }

    addAtHead(val: number): void {
        this.addAtIndex(0, val);
    }

    addAtTail(val: number): void {
        this.addAtIndex(this.size, val);
    }

    addAtIndex(index: number, val: number): void {
        if (index > this.size) return;
        const after = index === this.size ? this.tail : this.nodeAt(index);
        const before = after.prev!;
        const node = new DoublyNode(val);
        node.prev = before;
        node.next = after;
        before.next = node;
        after.prev = node;
        this.size++;
    }

    deleteAtIndex(index: number): void {
        if (index >= this.size) return;
        const node = this.nodeAt(index);
        node.prev!.next = node.next;
        node.next!.prev = node.prev;
        this.size--;
    }
}