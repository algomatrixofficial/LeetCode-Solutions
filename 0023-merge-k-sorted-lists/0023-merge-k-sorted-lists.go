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

func mergeKLists(lists []*ListNode) *ListNode {
    var result *ListNode
    for _, head := range lists {
        result = mergeTwo(result, head)
    }
    return result
}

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
*/

type NodeHeap []*ListNode

func (h NodeHeap) Len() int           { return len(h) }
func (h NodeHeap) Less(i, j int) bool { return h[i].Val < h[j].Val }
func (h NodeHeap) Swap(i, j int)      { h[i], h[j] = h[j], h[i] }
func (h *NodeHeap) Push(x any)        { *h = append(*h, x.(*ListNode)) }
func (h *NodeHeap) Pop() any {
    old := *h
    node := old[len(old)-1]
    *h = old[:len(old)-1]
    return node
}

func mergeKLists(lists []*ListNode) *ListNode {
    h := &NodeHeap{}
    for _, head := range lists {
        if head != nil {
            heap.Push(h, head)
        }
    }
    dummy := &ListNode{}
    tail := dummy
    for h.Len() > 0 {
        smallest := heap.Pop(h).(*ListNode)
        tail.Next = smallest
        tail = smallest
        if smallest.Next != nil {
            heap.Push(h, smallest.Next)
        }
    }
    return dummy.Next
}