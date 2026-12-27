/*
Brute Force

func mergeKLists(lists []*ListNode) *ListNode {
    values := []int{}
    for _, head := range lists {
        for curr := head; curr != nil; curr = curr.Next {
            values = append(values, curr.Val)
        }
    }
    sort.Ints(values)
    dummy := &ListNode{}
    tail := dummy
    for _, val := range values {
        tail.Next = &ListNode{Val: val}
        tail = tail.Next
    }
    return dummy.Next
}
*/

/*
Better Approach

func mergeTwo(first, second *ListNode) *ListNode {
    dummy := &ListNode{}
    tail := dummy
    for first != nil && second != nil {
        if first.Val <= second.Val {
            tail.Next = first
            first = first.Next
        } else {
            tail.Next = second
            second = second.Next
        }
        tail = tail.Next
    }
    if first != nil {
        tail.Next = first
    } else {
        tail.Next = second
    }
    return dummy.Next
}

func mergeKLists(lists []*ListNode) *ListNode {
    var result *ListNode
    for _, head := range lists {
        result = mergeTwo(result, head)
    }
    return result
}
*/

func mergeKLists(lists []*ListNode) *ListNode {
    heap := []*ListNode{}
    push := func(node *ListNode) {
        heap = append(heap, node)
        for i := len(heap) - 1; i > 0; {
            p := (i - 1) / 2
            if heap[p].Val <= heap[i].Val {
                break
            }
            heap[p], heap[i] = heap[i], heap[p]
            i = p
        }
    }
    pop := func() *ListNode {
        top := heap[0]
        last := len(heap) - 1
        heap[0] = heap[last]
        heap = heap[:last]
        for i := 0; ; {
            l, r, m := 2*i+1, 2*i+2, i
            if l < len(heap) && heap[l].Val < heap[m].Val {
                m = l
            }
            if r < len(heap) && heap[r].Val < heap[m].Val {
                m = r
            }
            if m == i {
                break
            }
            heap[m], heap[i] = heap[i], heap[m]
            i = m
        }
        return top
    }
    for _, head := range lists {
        if head != nil {
            push(head)
        }
    }
    dummy := &ListNode{}
    tail := dummy
    for len(heap) > 0 {
        smallest := pop()
        tail.Next = smallest
        tail = tail.Next
        if smallest.Next != nil {
            push(smallest.Next)
        }
    }
    return dummy.Next
}
