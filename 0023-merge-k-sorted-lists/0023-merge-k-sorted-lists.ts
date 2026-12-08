/*
Brute Force

function mergeKLists(lists: Array<ListNode | null>): ListNode | null {
    const values: number[] = [];
    for (const head of lists)
        for (let curr = head; curr !== null; curr = curr.next) values.push(curr.val);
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
    let result: ListNode | null = null;
    for (const head of lists) result = mergeTwo(result, head);
    return result;
}

function mergeTwo(first: ListNode | null, second: ListNode | null): ListNode | null {
    const dummy = new ListNode(0);
    let tail = dummy;
    while (first !== null && second !== null) {
        if (first.val <= second.val) {
            tail.next = first;
            first = first.next;
        } else {
            tail.next = second;
            second = second.next;
        }
        tail = tail.next;
    }
    tail.next = first !== null ? first : second;
    return dummy.next;
}
*/

function mergeKLists(lists: Array<ListNode | null>): ListNode | null {
    const heap: ListNode[] = [];
    const push = (node: ListNode): void => {
        heap.push(node);
        let i = heap.length - 1;
        while (i > 0) {
            const parent = (i - 1) >> 1;
            if (heap[parent].val <= heap[i].val) break;
            [heap[parent], heap[i]] = [heap[i], heap[parent]];
            i = parent;
        }
    };
    const pop = (): ListNode => {
        const top = heap[0], last = heap.pop()!;
        if (heap.length > 0) {
            heap[0] = last;
            let i = 0;
            while (true) {
                const left = 2 * i + 1, right = left + 1;
                let smallest = i;
                if (left < heap.length && heap[left].val < heap[smallest].val) smallest = left;
                if (right < heap.length && heap[right].val < heap[smallest].val) smallest = right;
                if (smallest === i) break;
                [heap[smallest], heap[i]] = [heap[i], heap[smallest]];
                i = smallest;
            }
        }
        return top;
    };
    for (const head of lists) if (head !== null) push(head);
    const dummy = new ListNode(0);
    let tail = dummy;
    while (heap.length > 0) {
        const smallest = pop();
        tail.next = smallest;
        tail = smallest;
        if (smallest.next !== null) push(smallest.next);
    }
    return dummy.next;
}