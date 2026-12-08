/*
Brute Force

function deleteMiddle(head: ListNode | null): ListNode | null {
    if (head!.next === null) return null;
    const nodes: ListNode[] = [];
    for (let curr = head; curr !== null; curr = curr.next) nodes.push(curr);
    const mid = Math.floor(nodes.length / 2);
    nodes[mid - 1].next = nodes[mid].next;
    return head;
}
*/

/*
Better Approach

function deleteMiddle(head: ListNode | null): ListNode | null {
    if (head!.next === null) return null;
    let n = 0;
    for (let curr = head; curr !== null; curr = curr.next) n++;
    let curr = head!;
    for (let i = 0; i < Math.floor(n / 2) - 1; i++) curr = curr.next!;
    curr.next = curr.next!.next;
    return head;
}
*/

function deleteMiddle(head: ListNode | null): ListNode | null {
    if (head!.next === null) return null;
    let slow = head!, fast = head!.next.next;
    while (fast !== null && fast.next !== null) {
        slow = slow.next!;
        fast = fast.next.next;
    }
    slow.next = slow.next!.next;
    return head;
}