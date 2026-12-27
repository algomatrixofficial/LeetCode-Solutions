/*
Brute Force

function mergeKLists(lists: Array<ListNode | null>): ListNode | null {
    const values: number[] = [];
    for (const head of lists)
        for (let curr = head; curr; curr = curr.next) values.push(curr.val);
    values.sort((a, b) => a - b);
    const dummy = new ListNode(0);
    let tail = dummy;
    for (const val of values) {
        tail.next = new ListNode(val);
        tail = tail.next;
    }
    return dummy.next;
}
*/

/*
Better Approach

function mergeKLists(lists: Array<ListNode | null>): ListNode | null {
    const mergeTwo = (first: ListNode | null, second: ListNode | null): ListNode | null => {
        const dummy = new ListNode(0);
        let tail = dummy;
        while (first && second) {
            if (first.val <= second.val) {
                tail.next = first;
                first = first.next;
            } else {
                tail.next = second;
                second = second.next;
            }
            tail = tail.next;
        }
        tail.next = first ? first : second;
        return dummy.next;
    };
    let result: ListNode | null = null;
    for (const head of lists) result = mergeTwo(result, head);
    return result;
}
*/

function mergeKLists(lists: Array<ListNode | null>): ListNode | null {
    const heap: ListNode[] = [];
    const push = (node: ListNode): void => {
        heap.push(node);
        let i = heap.length - 1;
        while (i > 0) {
            const p = (i - 1) >> 1;
            if (heap[p].val <= heap[i].val) break;
            [heap[p], heap[i]] = [heap[i], heap[p]];
            i = p;
        }
    };
    const pop = (): ListNode => {
        const top = heap[0];
        const last = heap.pop()!;
        if (heap.length > 0) {
            heap[0] = last;
            let i = 0;
            while (true) {
                const l = 2 * i + 1, r = l + 1;
                let m = i;
                if (l < heap.length && heap[l].val < heap[m].val) m = l;
                if (r < heap.length && heap[r].val < heap[m].val) m = r;
                if (m === i) break;
                [heap[m], heap[i]] = [heap[i], heap[m]];
                i = m;
            }
        }
        return top;
    };
    for (const head of lists) if (head) push(head);
    const dummy = new ListNode(0);
    let tail = dummy;
    while (heap.length > 0) {
        const smallest = pop();
        tail.next = smallest;
        tail = tail.next;
        if (smallest.next) push(smallest.next);
    }
    return dummy.next;
}
