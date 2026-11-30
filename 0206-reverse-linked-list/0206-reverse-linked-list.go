/*
Brute Force

func reverseList(head *ListNode) *ListNode {
    v := []int{}
    for p := head; p != nil; p = p.Next {
        v = append(v, p.Val)
    }
    p := head
    for i := len(v) - 1; i >= 0; i-- {
        p.Val = v[i]
        p = p.Next
    }
    return head
}
*/

/*
Better Approach

func reverseList(head *ListNode) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    rest := reverseList(head.Next)
    head.Next.Next = head
    head.Next = nil
    return rest
}
*/

func reverseList(head *ListNode) *ListNode {
    var prev *ListNode
    for head != nil {
        nxt := head.Next
        head.Next = prev
        prev = head
        head = nxt
    }
    return prev
}
