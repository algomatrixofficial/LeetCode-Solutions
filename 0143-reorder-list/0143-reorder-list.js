/*
Brute Force

var reorderList = function(head) {
    let cur = head;
    while (cur && cur.next && cur.next.next) {
        let prev = cur;
        while (prev.next.next) prev = prev.next;
        const last = prev.next;
        prev.next = null;
        last.next = cur.next;
        cur.next = last;
        cur = last.next;
    }
};
*/

/*
Better Approach

var reorderList = function(head) {
    const nodes = [];
    for (let p = head; p; p = p.next) nodes.push(p);
    let i = 0, j = nodes.length - 1;
    while (i < j) {
        nodes[i].next = nodes[j];
        i++;
        if (i === j) break;
        nodes[j].next = nodes[i];
        j--;
    }
    nodes[i].next = null;
};
*/

var reorderList = function(head) {
    let slow = head, fast = head;
    while (fast.next && fast.next.next) {
        slow = slow.next;
        fast = fast.next.next;
    }
    let prev = null, cur = slow.next;
    slow.next = null;
    while (cur) {
        const nxt = cur.next;
        cur.next = prev;
        prev = cur;
        cur = nxt;
    }
    let first = head, second = prev;
    while (second) {
        const a = first.next, b = second.next;
        first.next = second;
        second.next = a;
        first = a;
        second = b;
    }
};
