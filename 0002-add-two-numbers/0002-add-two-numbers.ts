/*
Brute Force

function addTwoNumbers(l1: ListNode | null, l2: ListNode | null): ListNode | null {
    const a: number[] = [], b: number[] = [];
    for (let p = l1; p; p = p.next) a.push(p.val);
    for (let p = l2; p; p = p.next) b.push(p.val);
    const sum: number[] = [];
    let carry = 0;
    for (let i = 0; i < Math.max(a.length, b.length); i++) {
        const s = carry + (a[i] ?? 0) + (b[i] ?? 0);
        sum.push(s % 10);
        carry = Math.floor(s / 10);
    }
    if (carry) sum.push(carry);
    const dummy = new ListNode(0);
    let cur = dummy;
    for (const d of sum) {
        cur.next = new ListNode(d);
        cur = cur.next;
    }
    return dummy.next;
}
*/

/*
Better Approach

function addTwoNumbers(l1: ListNode | null, l2: ListNode | null): ListNode | null {
    const add = (a: ListNode | null, b: ListNode | null, carry: number): ListNode | null => {
        if (!a && !b && !carry) return null;
        const s = carry + (a ? a.val : 0) + (b ? b.val : 0);
        const node = new ListNode(s % 10);
        node.next = add(a ? a.next : null, b ? b.next : null, Math.floor(s / 10));
        return node;
    };
    return add(l1, l2, 0);
}
*/

function addTwoNumbers(l1: ListNode | null, l2: ListNode | null): ListNode | null {
    const dummy = new ListNode(0);
    let cur = dummy;
    let carry = 0;
    while (l1 || l2 || carry) {
        let s = carry;
        if (l1) {
            s += l1.val;
            l1 = l1.next;
        }
        if (l2) {
            s += l2.val;
            l2 = l2.next;
        }
        cur.next = new ListNode(s % 10);
        cur = cur.next;
        carry = Math.floor(s / 10);
    }
    return dummy.next;
}
