/*
Brute Force

func removeNthFromEnd(head *ListNode, n int) *ListNode {
    count := 0
    for curr := head; curr != nil; curr = curr.Next {
        count++
    }
    if count == n {
        return head.Next
    }
    curr := head
    for i := 0; i < count-n-1; i++ {
        curr = curr.Next
    }
    curr.Next = curr.Next.Next
    return head
}
*/

/*
Better Approach

func removeNthFromEnd(head *ListNode, n int) *ListNode {
    nodes := []*ListNode{}
    for curr := head; curr != nil; curr = curr.Next {
        nodes = append(nodes, curr)
    }
    index := len(nodes) - n
    if index == 0 {
        return head.Next
    }
    nodes[index-1].Next = nodes[index].Next
    return head
}
*/

func removeNthFromEnd(head *ListNode, n int) *ListNode {
    dummy := &ListNode{Next: head}
    slow, fast := dummy, dummy
    for i := 0; i < n; i++ {
        fast = fast.Next
    }
    for fast.Next != nil {
        slow = slow.Next
        fast = fast.Next
    }
    slow.Next = slow.Next.Next
    return dummy.Next
}
