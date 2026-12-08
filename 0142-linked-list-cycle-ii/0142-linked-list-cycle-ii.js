/*
Brute Force

var detectCycle = function(head) {
    for (let curr = head; curr !== null; curr = curr.next) {
        let check = head;
        while (true) {
            if (curr.next === check) return check;
            if (check === curr) break;
            check = check.next;
        }
    }
    return null;
};
*/

/*
Better Approach

var detectCycle = function(head) {
    const visited = new Set();
    for (let curr = head; curr !== null; curr = curr.next) {
        if (visited.has(curr)) return curr;
        visited.add(curr);
    }
    return null;
};
*/

var detectCycle = function(head) {
    let slow = head, fast = head;
    while (fast !== null && fast.next !== null) {
        slow = slow.next;
        fast = fast.next.next;
        if (slow === fast) {
            slow = head;
            while (slow !== fast) {
                slow = slow.next;
                fast = fast.next;
            }
            return slow;
        }
    }
    return null;
};