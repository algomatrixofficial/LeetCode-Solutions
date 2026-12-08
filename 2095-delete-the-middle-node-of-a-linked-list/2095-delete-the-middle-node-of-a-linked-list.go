/*
Brute Force

func deleteMiddle(head *ListNode) *ListNode {
    if head.Next == nil {
        return nil
    }
    nodes := []*ListNode{}
    for curr := head; curr != nil; curr = curr.Next {
        nodes = append(nodes, curr)
    }
    mid := len(nodes) / 2
    nodes[mid-1].Next = nodes[mid].Next
    return head
}
*/

/*
Better Approach

func deleteMiddle(head *ListNode) *ListNode {
    if head.Next == nil {
        return nil
    }
    n := 0
    for curr := head; curr != nil; curr = curr.Next {
        n++
    }
    curr := head
    for i := 0; i < n/2-1; i++ {
        curr = curr.Next
    }
    curr.Next = curr.Next.Next
    return head
}
*/

func deleteMiddle(head *ListNode) *ListNode {
    if head.Next == nil {
        return nil
    }
    slow, fast := head, head.Next.Next
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
    }
    slow.Next = slow.Next.Next
    return head
}