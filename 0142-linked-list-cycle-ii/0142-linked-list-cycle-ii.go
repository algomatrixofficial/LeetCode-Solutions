/*
Brute Force

func detectCycle(head *ListNode) *ListNode {
    for curr := head; curr != nil; curr = curr.Next {
        check := head
        for {
            if curr.Next == check {
                return check
            }
            if check == curr {
                break
            }
            check = check.Next
        }
    }
    return nil
}
*/

/*
Better Approach

func detectCycle(head *ListNode) *ListNode {
    visited := map[*ListNode]bool{}
    for curr := head; curr != nil; curr = curr.Next {
        if visited[curr] {
            return curr
        }
        visited[curr] = true
    }
    return nil
}
*/

func detectCycle(head *ListNode) *ListNode {
    slow, fast := head, head
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
        if slow == fast {
            slow = head
            for slow != fast {
                slow = slow.Next
                fast = fast.Next
            }
            return slow
        }
    }
    return nil
}