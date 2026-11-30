/*
Brute Force

var reverseList = function(head) {
    const v = [];
    for (let p = head; p; p = p.next) v.push(p.val);
    let p = head;
    for (let i = v.length - 1; i >= 0; i--) {
        p.val = v[i];
        p = p.next;
    }
    return head;
};
*/

/*
Better Approach

var reverseList = function(head) {
    if (!head || !head.next) return head;
    const rest = reverseList(head.next);
    head.next.next = head;
    head.next = null;
    return rest;
};
*/

var reverseList = function(head) {
    let prev = null;
    while (head) {
        const nxt = head.next;
        head.next = prev;
        prev = head;
        head = nxt;
    }
    return prev;
};
