/*
Brute Force

function mergeTwoLists(list1: ListNode | null, list2: ListNode | null): ListNode | null {
    const v: number[] = [];
    for (let p = list1; p; p = p.next) v.push(p.val);
    for (let p = list2; p; p = p.next) v.push(p.val);
    v.sort((a, b) => a - b);
    const dummy = new ListNode(0);
    let cur = dummy;
    for (const x of v) {
        cur.next = new ListNode(x);
        cur = cur.next;
    }
    return dummy.next;
}
*/

/*
Better Approach

function mergeTwoLists(list1: ListNode | null, list2: ListNode | null): ListNode | null {
    if (!list1) return list2;
    if (!list2) return list1;
    if (list1.val <= list2.val) {
        list1.next = mergeTwoLists(list1.next, list2);
        return list1;
    }
    list2.next = mergeTwoLists(list1, list2.next);
    return list2;
}
*/

function mergeTwoLists(list1: ListNode | null, list2: ListNode | null): ListNode | null {
    const dummy = new ListNode(0);
    let cur = dummy;
    while (list1 && list2) {
        if (list1.val <= list2.val) {
            cur.next = list1;
            list1 = list1.next;
        } else {
            cur.next = list2;
            list2 = list2.next;
        }
        cur = cur.next;
    }
    cur.next = list1 ?? list2;
    return dummy.next;
}
