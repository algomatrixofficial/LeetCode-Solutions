/*
Brute Force

function getIntersectionNode(headA: ListNode | null, headB: ListNode | null): ListNode | null {
    const seen = new Set<ListNode>();
    for (let a = headA; a !== null; a = a.next) seen.add(a);
    for (let b = headB; b !== null; b = b.next)
        if (seen.has(b)) return b;
    return null;
}
*/

/*
Better Approach

function getIntersectionNode(headA: ListNode | null, headB: ListNode | null): ListNode | null {
    const length = (node: ListNode | null): number => {
        let count = 0;
        for (; node !== null; node = node.next) count++;
        return count;
    };
    let lenA = length(headA), lenB = length(headB);
    let a = headA, b = headB;
    while (lenA > lenB) { a = a!.next; lenA--; }
    while (lenB > lenA) { b = b!.next; lenB--; }
    while (a !== b) {
        a = a!.next;
        b = b!.next;
    }
    return a;
}
*/

function getIntersectionNode(headA: ListNode | null, headB: ListNode | null): ListNode | null {
    let a = headA, b = headB;
    while (a !== b) {
        a = a === null ? headB : a.next;
        b = b === null ? headA : b.next;
    }
    return a;
}