/*
Brute Force

function sortList(head: ListNode | null): ListNode | null {
    const dummy = new ListNode(0);
    let curr = head;
    while (curr !== null) {
        const next = curr.next;
        let prev = dummy;
        while (prev.next !== null && prev.next.val < curr.val) prev = prev.next;
        curr.next = prev.next;
        prev.next = curr;
        curr = next;
    }
    return dummy.next;
}
*/

/*
Better Approach

function sortList(head: ListNode | null): ListNode | null {
    const values: number[] = [];
    for (let curr = head; curr !== null; curr = curr.next) values.push(curr.val);
    values.sort((a, b) => a - b);
    let i = 0;
    for (let curr = head; curr !== null; curr = curr.next) curr.val = values[i++];
    return head;
}
*/

function sortList(head: ListNode | null): ListNode | null {
    if (head === null || head.next === null) return head;
    const middle = findMiddle(head);
    let right: ListNode | null = middle.next;
    middle.next = null;
    const left = sortList(head);
    right = sortList(right);
    return merge(left, right);
}

function findMiddle(head: ListNode): ListNode {
    let slow = head, fast = head.next;
    while (fast !== null && fast.next !== null) {
        slow = slow.next!;
        fast = fast.next.next;
    }
    return slow;
}

function merge(left: ListNode | null, right: ListNode | null): ListNode | null {
    const dummy = new ListNode(0);
    let tail = dummy;
    while (left !== null && right !== null) {
        if (left.val <= right.val) {
            tail.next = left;
            left = left.next;
        } else {
            tail.next = right;
            right = right.next;
        }
        tail = tail.next;
    }
    tail.next = left !== null ? left : right;
    return dummy.next;
}