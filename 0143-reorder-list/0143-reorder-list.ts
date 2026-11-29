/*
Brute Force

function reorderList(head: ListNode | null): void {
    let cur = head;
    while (cur && cur.next && cur.next.next) {
        let prev = cur;
        while (prev.next!.next) prev = prev.next!;
        const last = prev.next!;
        prev.next = null;
        last.next = cur.next;
        cur.next = last;
        cur = last.next;
    }
}
*/

/*
Better Approach

function reorderList(head: ListNode | null): void {
    const nodes: ListNode[] = [];
    for (let p = head; p; p = p.next) nodes.push(p);
    let i = 0, j = nodes.length - 1;
    while (i < j) {
        nodes[i].next = nodes[j];
        i++;
        if (i === j) break;
        nodes[j].next = nodes[i];
        j--;
    }
    nodes[i].next = null;
}
*/

function reorderList(head: ListNode | null): void {
    let slow = head!, fast = head!;
    while (fast.next && fast.next.next) {
        slow = slow.next!;
        fast = fast.next.next;
    }
    let prev: ListNode | null = null, cur = slow.next;
    slow.next = null;
    while (cur) {
        const nxt = cur.next;
        cur.next = prev;
        prev = cur;
        cur = nxt;
    }
    let first: ListNode | null = head, second = prev;
    while (second) {
        const a = first!.next, b: ListNode | null = second.next;
        first!.next = second;
        second.next = a;
        first = a;
        second = b;
    }
}
