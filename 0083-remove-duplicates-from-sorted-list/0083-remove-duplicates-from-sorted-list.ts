/*
Brute Force

function deleteDuplicates(head: ListNode | null): ListNode | null {
    if (head === null) return null;
    const vals: number[] = [head.val];
    for (let curr = head.next; curr !== null; curr = curr.next)
        if (curr.val !== vals[vals.length - 1]) vals.push(curr.val);
    const dummy = new ListNode(0);
    let tail = dummy;
    for (const val of vals) {
        tail.next = new ListNode(val);
        tail = tail.next;
    }
    return dummy.next;
}
*/

/*
Better Approach

function deleteDuplicates(head: ListNode | null): ListNode | null {
    if (head === null || head.next === null) return head;
    head.next = deleteDuplicates(head.next);
    if (head.val === head.next!.val) head.next = head.next!.next;
    return head;
}
*/

function deleteDuplicates(head: ListNode | null): ListNode | null {
    let curr = head;
    while (curr !== null && curr.next !== null) {
        if (curr.val === curr.next.val) curr.next = curr.next.next;
        else curr = curr.next;
    }
    return head;
}