/*
Brute Force

func sortList(head *ListNode) *ListNode {
    dummy := &ListNode{}
    curr := head
    for curr != nil {
        next := curr.Next
        prev := dummy
        for prev.Next != nil && prev.Next.Val < curr.Val {
            prev = prev.Next
        }
        curr.Next = prev.Next
        prev.Next = curr
        curr = next
    }
    return dummy.Next
}
*/

/*
Better Approach

func sortList(head *ListNode) *ListNode {
    values := []int{}
    for curr := head; curr != nil; curr = curr.Next {
        values = append(values, curr.Val)
    }
    sort.Ints(values)
    i := 0
    for curr := head; curr != nil; curr = curr.Next {
        curr.Val = values[i]
        i++
    }
    return head
}
*/

func sortList(head *ListNode) *ListNode {
    if head == nil || head.Next == nil {
        return head
    }
    middle := findMiddle(head)
    right := middle.Next
    middle.Next = nil
    left := sortList(head)
    right = sortList(right)
    return merge(left, right)
}

func findMiddle(head *ListNode) *ListNode {
    slow, fast := head, head.Next
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
    }
    return slow
}

func merge(left, right *ListNode) *ListNode {
    dummy := &ListNode{}
    tail := dummy
    for left != nil && right != nil {
        if left.Val <= right.Val {
            tail.Next = left
            left = left.Next
        } else {
            tail.Next = right
            right = right.Next
        }
        tail = tail.Next
    }
    if left != nil {
        tail.Next = left
    } else {
        tail.Next = right
    }
    return dummy.Next
}