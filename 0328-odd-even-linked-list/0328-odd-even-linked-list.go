/*
Brute Force

func oddEvenList(head *ListNode) *ListNode {
    if head == nil {
        return head
    }
    values := []int{}
    curr := head
    for curr != nil && curr.Next != nil {
        values = append(values, curr.Val)
        curr = curr.Next.Next
    }
    if curr != nil {
        values = append(values, curr.Val)
    }
    curr = head.Next
    for curr != nil && curr.Next != nil {
        values = append(values, curr.Val)
        curr = curr.Next.Next
    }
    if curr != nil {
        values = append(values, curr.Val)
    }
    i := 0
    for curr = head; curr != nil; curr = curr.Next {
        curr.Val = values[i]
        i++
    }
    return head
}
*/

/*
Better Approach

func oddEvenList(head *ListNode) *ListNode {
    if head == nil {
        return head
    }
    odds, evens := []*ListNode{}, []*ListNode{}
    index := 1
    for curr := head; curr != nil; curr = curr.Next {
        if index%2 == 1 {
            odds = append(odds, curr)
        } else {
            evens = append(evens, curr)
        }
        index++
    }
    nodes := append(odds, evens...)
    total := len(nodes)
    for i := 0; i < total-1; i++ {
        nodes[i].Next = nodes[i+1]
    }
    nodes[total-1].Next = nil
    return nodes[0]
}
*/

func oddEvenList(head *ListNode) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    odd, even := head, head.Next
    evenHead := even
    for even != nil && even.Next != nil {
        odd.Next = even.Next
        odd = odd.Next
        even.Next = odd.Next
        even = even.Next
    }
    odd.Next = evenHead
    return head
}