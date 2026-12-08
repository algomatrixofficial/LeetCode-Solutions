/*
Brute Force

function detectCycle(head: ListNode | null): ListNode | null {
    for (let curr = head; curr !== null; curr = curr.next) {
        let check: ListNode | null = head;
        while (true) {
            if (curr.next === check) return check;
            if (check === curr) break;
            check = check!.next;
        }
    }
    return null;
}
*/

/*
Better Approach

function detectCycle(head: ListNode | null): ListNode | null {
    const visited = new Set<ListNode>();
    for (let curr = head; curr !== null; curr = curr.next) {
        if (visited.has(curr)) return curr;
        visited.add(curr);
    }
    return null;
}
*/

function detectCycle(head: ListNode | null): ListNode | null {
    let slow = head, fast = head;
    while (fast !== null && fast.next !== null) {
        slow = slow!.next;
        fast = fast.next.next;
        if (slow === fast) {
            slow = head;
            while (slow !== fast) {
                slow = slow!.next;
                fast = fast!.next;
            }
            return slow;
        }
    }
    return null;
}