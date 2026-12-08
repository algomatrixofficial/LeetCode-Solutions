/*
Brute Force

function hasCycle(head: ListNode | null): boolean {
    for (let curr = head; curr !== null; curr = curr.next) {
        let check: ListNode | null = head;
        while (true) {
            if (curr.next === check) return true;
            if (check === curr) break;
            check = check!.next;
        }
    }
    return false;
}
*/

/*
Better Approach

function hasCycle(head: ListNode | null): boolean {
    const visited = new Set<ListNode>();
    for (let curr = head; curr !== null; curr = curr.next) {
        if (visited.has(curr)) return true;
        visited.add(curr);
    }
    return false;
}
*/

function hasCycle(head: ListNode | null): boolean {
    let slow = head, fast = head;
    while (fast !== null && fast.next !== null) {
        slow = slow!.next;
        fast = fast.next.next;
        if (slow === fast) return true;
    }
    return false;
}