/*
Brute Force

function reverseList(head: ListNode | null): ListNode | null {
    const v: number[] = [];
    for (let p = head; p; p = p.next) v.push(p.val);
    let p = head;
    for (let i = v.length - 1; i >= 0; i--) {
        p!.val = v[i];
        p = p!.next;
    }
    return head;
}
*/

/*
Better Approach

function reverseList(head: ListNode | null): ListNode | null {
    if (!head || !head.next) return head;
    const rest = reverseList(head.next);
    head.next.next = head;
    head.next = null;
    return rest;
}
*/

function reverseList(head: ListNode | null): ListNode | null {
    let prev: ListNode | null = null;
    while (head) {
        const nxt: ListNode | null = head.next;
        head.next = prev;
        prev = head;
        head = nxt;
    }
    return prev;
}
