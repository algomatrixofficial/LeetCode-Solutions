/*
Brute Force

function removeElements(head: ListNode | null, val: number): ListNode | null {
    const v: number[] = [];
    for (let p = head; p; p = p.next) if (p.val !== val) v.push(p.val);
    const dummy = new ListNode(0);
    let cur = dummy;
    for (const x of v) {
        cur.next = new ListNode(x);
        cur = cur.next;
    }
    return dummy.next;
}
*/

/*
Better Approach

function removeElements(head: ListNode | null, val: number): ListNode | null {
    if (!head) return null;
    head.next = removeElements(head.next, val);
    return head.val === val ? head.next : head;
}
*/

function removeElements(head: ListNode | null, val: number): ListNode | null {
    const dummy = new ListNode(0, head);
    let cur = dummy;
    while (cur.next) {
        if (cur.next.val === val) cur.next = cur.next.next;
        else cur = cur.next;
    }
    return dummy.next;
}
