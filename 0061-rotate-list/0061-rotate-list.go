/*
Brute Force

func rotateRight(head *ListNode, k int) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    for move := 1; move <= k; move++ {
        prev := head
        for prev.Next.Next != nil {
            prev = prev.Next
        }
        last := prev.Next
        prev.Next = nil
        last.Next = head
        head = last
    }
    return head
}
*/

/*
Better Approach

func rotateRight(head *ListNode, k int) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    n := 0
    for curr := head; curr != nil; curr = curr.Next {
        n++
    }
    k = k % n
    for move := 1; move <= k; move++ {
        prev := head
        for prev.Next.Next != nil {
            prev = prev.Next
        }
        last := prev.Next
        prev.Next = nil
        last.Next = head
        head = last
    }
    return head
}
*/

func rotateRight(head *ListNode, k int) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    length, tail := 1, head
    for tail.Next != nil {
        tail = tail.Next
        length++
    }
    k = k % length
    if k == 0 {
        return head
    }
    tail.Next = head
    newTail := head
    for i := 0; i < length-k-1; i++ {
        newTail = newTail.Next
    }
    head = newTail.Next
    newTail.Next = nil
    return head
}