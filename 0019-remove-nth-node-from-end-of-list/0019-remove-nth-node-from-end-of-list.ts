/*
Brute Force

function removeNthFromEnd(head: ListNode | null, n: number): ListNode | null {
    let count = 0;
    for (let curr = head; curr !== null; curr = curr.next) count++;
    if (count === n) return head!.next;
    let curr = head!;
    for (let i = 0; i < count - n - 1; i++) curr = curr.next!;
    curr.next = curr.next!.next;
    return head;
}
*/

/*
Better Approach

function removeNthFromEnd(head: ListNode | null, n: number): ListNode | null {
    const nodes: ListNode[] = [];
    for (let curr = head; curr !== null; curr = curr.next) nodes.push(curr);
    const index = nodes.length - n;
    if (index === 0) return head!.next;
    nodes[index - 1].next = nodes[index].next;
    return head;
}
*/

function removeNthFromEnd(head: ListNode | null, n: number): ListNode | null {
    const dummy = new ListNode(0, head);
    let slow: ListNode = dummy, fast: ListNode = dummy;
    for (let i = 0; i < n; i++) fast = fast.next!;
    while (fast.next !== null) {
        slow = slow.next!;
        fast = fast.next;
    }
    slow.next = slow.next!.next;
    return dummy.next;
}