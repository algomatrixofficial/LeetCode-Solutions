/*
Brute Force

var copyRandomList = function(head) {
    if (head === null) return null;
    const copyHead = new _Node(head.val, null, null);
    let tail = copyHead;
    for (let curr = head.next; curr !== null; curr = curr.next) {
        tail.next = new _Node(curr.val, null, null);
        tail = tail.next;
    }
    for (let curr = head, copy = copyHead; curr !== null; curr = curr.next, copy = copy.next) {
        if (curr.random === null) continue;
        let index = 0;
        for (let walker = head; walker !== curr.random; walker = walker.next) index++;
        let target = copyHead;
        for (let count = 1; count <= index; count++) target = target.next;
        copy.random = target;
    }
    return copyHead;
};
*/

/*
Better Approach

var copyRandomList = function(head) {
    const map = new Map([[null, null]]);
    for (let curr = head; curr !== null; curr = curr.next) map.set(curr, new _Node(curr.val, null, null));
    for (let curr = head; curr !== null; curr = curr.next) {
        map.get(curr).next = map.get(curr.next);
        map.get(curr).random = map.get(curr.random);
    }
    return map.get(head);
};
*/

var copyRandomList = function(head) {
    if (head === null) return null;
    for (let curr = head; curr !== null; ) {
        const copy = new _Node(curr.val, curr.next, null);
        curr.next = copy;
        curr = copy.next;
    }
    for (let curr = head; curr !== null; curr = curr.next.next)
        if (curr.random !== null) curr.next.random = curr.random.next;
    const copyHead = head.next;
    for (let curr = head; curr !== null; curr = curr.next) {
        const copy = curr.next;
        curr.next = copy.next;
        if (copy.next !== null) copy.next = copy.next.next;
    }
    return copyHead;
};