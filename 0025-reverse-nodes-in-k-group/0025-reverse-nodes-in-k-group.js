/*
Brute Force

var reverseKGroup = function(head, k) {
    const v = [];
    for (let p = head; p; p = p.next) v.push(p.val);
    for (let i = 0; i + k <= v.length; i += k) {
        const part = v.slice(i, i + k).reverse();
        for (let j = 0; j < k; j++) v[i + j] = part[j];
    }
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

var reverseKGroup = function(head, k) {
    let p = head;
    for (let i = 0; i < k; i++) {
        if (!p) return head;
        p = p.next;
    }
    let prev = reverseKGroup(p, k);
    let cur = head;
    for (let i = 0; i < k; i++) {
        const nxt = cur.next;
        cur.next = prev;
        prev = cur;
        cur = nxt;
    }
    return prev;
};
*/

var reverseKGroup = function(head, k) {
    const dummy = new ListNode(0, head);
    let groupPrev = dummy;
    while (true) {
        let kth = groupPrev;
        for (let i = 0; i < k && kth; i++) kth = kth.next;
        if (!kth) break;
        const groupNext = kth.next;
        let prev = groupNext;
        let cur = groupPrev.next;
        while (cur !== groupNext) {
            const nxt = cur.next;
            cur.next = prev;
            prev = cur;
            cur = nxt;
        }
        const first = groupPrev.next;
        groupPrev.next = kth;
        groupPrev = first;
    }
    return dummy.next;
};
