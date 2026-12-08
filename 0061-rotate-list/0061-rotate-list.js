/*
Brute Force

var rotateRight = function(head, k) {
    if (head === null || head.next === null) return head;
    for (let move = 1; move <= k; move++) {
        let prev = head;
        while (prev.next.next !== null) prev = prev.next;
        const last = prev.next;
        prev.next = null;
        last.next = head;
        head = last;
    }
    return head;
};
*/

/*
Better Approach

var rotateRight = function(head, k) {
    if (head === null || head.next === null) return head;
    let n = 0;
    for (let curr = head; curr !== null; curr = curr.next) n++;
    k = k % n;
    for (let move = 1; move <= k; move++) {
        let prev = head;
        while (prev.next.next !== null) prev = prev.next;
        const last = prev.next;
        prev.next = null;
        last.next = head;
        head = last;
    }
    return head;
};
*/

var rotateRight = function(head, k) {
    if (head === null || head.next === null) return head;
    let len = 1, tail = head;
    while (tail.next !== null) {
        tail = tail.next;
        len++;
    }
    k = k % len;
    if (k === 0) return head;
    tail.next = head;
    let newTail = head;
    for (let i = 0; i < len - k - 1; i++) newTail = newTail.next;
    head = newTail.next;
    newTail.next = null;
    return head;
};