/*
Brute Force

func deleteDuplicates(head *ListNode) *ListNode {
    if head == nil {
        return nil
    }
    vals := []int{head.Val}
    for curr := head.Next; curr != nil; curr = curr.Next {
        if curr.Val != vals[len(vals)-1] {
            vals = append(vals, curr.Val)
        }
    }
    dummy := &ListNode{}
    tail := dummy
    for _, val := range vals {
        tail.Next = &ListNode{Val: val}
        tail = tail.Next
    }
    return dummy.Next
}
*/

/*
Better Approach

func deleteDuplicates(head *ListNode) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    head.Next = deleteDuplicates(head.Next)
    if head.Val == head.Next.Val {
        head.Next = head.Next.Next
    }
    return head
}
*/

func deleteDuplicates(head *ListNode) *ListNode {
    curr := head
    for curr != nil && curr.Next != nil {
        if curr.Val == curr.Next.Val {
            curr.Next = curr.Next.Next
        } else {
            curr = curr.Next
        }
    }
    return head
}