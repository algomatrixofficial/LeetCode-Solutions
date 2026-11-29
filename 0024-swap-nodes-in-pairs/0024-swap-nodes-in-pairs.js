/*
Brute Force

var swapPairs = function(head) {
    const v = [];
    for (let p = head; p; p = p.next) v.push(p.val);
    for (let i = 0; i + 1 < v.length; i += 2) [v[i], v[i + 1]] = [v[i + 1], v[i]];
    let p = head;
    for (const x of v) {
        p.val = x;
        p = p.next;
    }
    return head;
};
*/

/*
Better Approach

var swapPairs = function(head) {
    if (!head || !head.next) return head;
    const second = head.next;
    head.next = swapPairs(second.next);
    second.next = head;
    return second;
};
*/

var swapPairs = function(head) {
    const dummy = new ListNode(0, head);
    let prev = dummy;
    while (prev.next && prev.next.next) {
        const a = prev.next;
        const b = a.next;
        a.next = b.next;
        b.next = a;
        prev.next = b;
        prev = a;
    }
    return dummy.next;
};
