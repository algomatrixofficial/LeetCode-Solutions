/*
Brute Force

var isPalindrome = function(head) {
    const v = [];
    for (let p = head; p; p = p.next) v.push(p.val);
    for (let i = 0, j = v.length - 1; i < j; i++, j--) if (v[i] !== v[j]) return false;
    return true;
};
*/

/*
Better Approach

var isPalindrome = function(head) {
    const st = [];
    for (let p = head; p; p = p.next) st.push(p.val);
    for (let p = head; p; p = p.next) if (p.val !== st.pop()) return false;
    return true;
};
*/

var isPalindrome = function(head) {
    let slow = head, fast = head;
    while (fast && fast.next) {
        slow = slow.next;
        fast = fast.next.next;
    }
    let prev = null;
    while (slow) {
        const nxt = slow.next;
        slow.next = prev;
        prev = slow;
        slow = nxt;
    }
    for (let a = head, b = prev; b; a = a.next, b = b.next) if (a.val !== b.val) return false;
    return true;
};
