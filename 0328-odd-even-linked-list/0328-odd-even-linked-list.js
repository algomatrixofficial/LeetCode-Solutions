/*
Brute Force

var oddEvenList = function(head) {
    if (head === null) return head;
    const values = [];
    let curr = head;
    while (curr !== null && curr.next !== null) {
        values.push(curr.val);
        curr = curr.next.next;
    }
    if (curr !== null) values.push(curr.val);
    curr = head.next;
    while (curr !== null && curr.next !== null) {
        values.push(curr.val);
        curr = curr.next.next;
    }
    if (curr !== null) values.push(curr.val);
    let i = 0;
    for (curr = head; curr !== null; curr = curr.next) curr.val = values[i++];
    return head;
};
*/

/*
Better Approach

var oddEvenList = function(head) {
    if (head === null) return head;
    const odds = [], evens = [];
    let index = 1;
    for (let curr = head; curr !== null; curr = curr.next, index++) {
        if (index % 2 === 1) odds.push(curr);
        else evens.push(curr);
    }
    const nodes = [...odds, ...evens];
    const total = nodes.length;
    for (let i = 0; i < total - 1; i++) nodes[i].next = nodes[i + 1];
    nodes[total - 1].next = null;
    return nodes[0];
};
*/

var oddEvenList = function(head) {
    if (head === null || head.next === null) return head;
    let odd = head, even = head.next;
    const evenHead = even;
    while (even !== null && even.next !== null) {
        odd.next = even.next;
        odd = odd.next;
        even.next = odd.next;
        even = even.next;
    }
    odd.next = evenHead;
    return head;
};