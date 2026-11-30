/*
Brute Force

var removeElements = function(head, val) {
    const v = [];
    for (let p = head; p; p = p.next) if (p.val !== val) v.push(p.val);
    const dummy = new ListNode(0);
    let cur = dummy;
    for (const x of v) {
        cur.next = new ListNode(x);
        cur = cur.next;
    }
    return dummy.next;
};
*/

/*
Better Approach

var removeElements = function(head, val) {
    if (!head) return null;
    head.next = removeElements(head.next, val);
    return head.val === val ? head.next : head;
};
*/

var removeElements = function(head, val) {
    const dummy = new ListNode(0, head);
    let cur = dummy;
    while (cur.next) {
        if (cur.next.val === val) cur.next = cur.next.next;
        else cur = cur.next;
    }
    return dummy.next;
};
