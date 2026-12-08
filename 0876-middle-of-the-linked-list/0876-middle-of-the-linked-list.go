/*
Brute Force

func middleNode(head *ListNode) *ListNode {
    nodes := []*ListNode{}
    for curr := head; curr != nil; curr = curr.Next {
        nodes = append(nodes, curr)
    }
    return nodes[len(nodes)/2]
}
*/

/*
Better Approach

func middleNode(head *ListNode) *ListNode {
    n := 0
    for curr := head; curr != nil; curr = curr.Next {
        n++
    }
    curr := head
    for i := 0; i < n/2; i++ {
        curr = curr.Next
    }
    return curr
}
*/

func middleNode(head *ListNode) *ListNode {
    slow, fast := head, head
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
    }
    return slow
}