/*
Brute Force

function copyRandomList(head: _Node | null): _Node | null {
    if (head === null) return null;
    const copyHead = new _Node(head.val);
    let tail = copyHead;
    for (let curr = head.next; curr !== null; curr = curr.next) {
        tail.next = new _Node(curr.val);
        tail = tail.next;
    }
    let copy: _Node | null = copyHead;
    for (let curr: _Node | null = head; curr !== null; curr = curr.next, copy = copy!.next) {
        if (curr.random === null) continue;
        let index = 0;
        for (let walker: _Node | null = head; walker !== curr.random; walker = walker!.next) index++;
        let target: _Node = copyHead;
        for (let count = 1; count <= index; count++) target = target.next!;
        copy!.random = target;
    }
    return copyHead;
}
*/

/*
Better Approach

function copyRandomList(head: _Node | null): _Node | null {
    const map = new Map<_Node | null, _Node | null>([[null, null]]);
    for (let curr = head; curr !== null; curr = curr.next) map.set(curr, new _Node(curr.val));
    for (let curr = head; curr !== null; curr = curr.next) {
        map.get(curr)!.next = map.get(curr.next)!;
        map.get(curr)!.random = map.get(curr.random)!;
    }
    return map.get(head)!;
}
*/

function copyRandomList(head: _Node | null): _Node | null {
    if (head === null) return null;
    for (let curr: _Node | null = head; curr !== null; ) {
        const copy = new _Node(curr.val, curr.next, null);
        curr.next = copy;
        curr = copy.next;
    }
    for (let curr: _Node | null = head; curr !== null; curr = curr.next!.next)
        if (curr.random !== null) curr.next!.random = curr.random.next;
    const copyHead = head.next;
    for (let curr: _Node | null = head; curr !== null; curr = curr.next) {
        const copy = curr.next!;
        curr.next = copy.next;
        if (copy.next !== null) copy.next = copy.next.next;
    }
    return copyHead;
}