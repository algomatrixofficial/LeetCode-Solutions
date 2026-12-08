/*
Brute Force

var hasCycle = function(head) {
    for (let curr = head; curr !== null; curr = curr.next) {
        let check = head;
        while (true) {
            if (curr.next === check) return true;
            if (check === curr) break;
            check = check.next;
        }
    }
    return false;
};
*/

/*
Better Approach

var hasCycle = function(head) {
    const visited = new Set();
    for (let curr = head; curr !== null; curr = curr.next) {
        if (visited.has(curr)) return true;
        visited.add(curr);
    }
    return false;
};
*/

var hasCycle = function(head) {
    let slow = head, fast = head;
    while (fast !== null && fast.next !== null) {
        slow = slow.next;
        fast = fast.next.next;
        if (slow === fast) return true;
    }
    return false;
};