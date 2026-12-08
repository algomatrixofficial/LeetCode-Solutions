/*
Brute Force

function middleNode(head: ListNode | null): ListNode | null {
    const nodes: ListNode[] = [];
    for (let curr = head; curr !== null; curr = curr.next) nodes.push(curr);
    return nodes[Math.floor(nodes.length / 2)];
}
*/

/*
Better Approach

function middleNode(head: ListNode | null): ListNode | null {
    let n = 0;
    for (let curr = head; curr !== null; curr = curr.next) n++;
    let curr = head;
    for (let i = 0; i < Math.floor(n / 2); i++) curr = curr!.next;
    return curr;
}
*/

function middleNode(head: ListNode | null): ListNode | null {
    let slow = head, fast = head;
    while (fast !== null && fast.next !== null) {
        slow = slow!.next;
        fast = fast.next.next;
    }
    return slow;
}