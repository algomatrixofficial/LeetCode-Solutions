/*
Brute Force

func swapPairs(head *ListNode) *ListNode {
    v := []int{}
    for p := head; p != nil; p = p.Next {
        v = append(v, p.Val)
    }
    for i := 0; i+1 < len(v); i += 2 {
        v[i], v[i+1] = v[i+1], v[i]
    }
    p := head
    for _, x := range v {
        p.Val = x
        p = p.Next
    }
    return head
}
*/

/*
Better Approach

func swapPairs(head *ListNode) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    second := head.Next
    head.Next = swapPairs(second.Next)
    second.Next = head
    return second
}
*/

func swapPairs(head *ListNode) *ListNode {
    dummy := &ListNode{Next: head}
    prev := dummy
    for prev.Next != nil && prev.Next.Next != nil {
        a := prev.Next
        b := a.Next
        a.Next = b.Next
        b.Next = a
        prev.Next = b
        prev = a
    }
    return dummy.Next
}
