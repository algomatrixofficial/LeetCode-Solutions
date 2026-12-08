/*
Brute Force

func hasCycle(head *ListNode) bool {
    for curr := head; curr != nil; curr = curr.Next {
        check := head
        for {
            if curr.Next == check {
                return true
            }
            if check == curr {
                break
            }
            check = check.Next
        }
    }
    return false
}
*/

/*
Better Approach

func hasCycle(head *ListNode) bool {
    visited := map[*ListNode]bool{}
    for curr := head; curr != nil; curr = curr.Next {
        if visited[curr] {
            return true
        }
        visited[curr] = true
    }
    return false
}
*/

func hasCycle(head *ListNode) bool {
    slow, fast := head, head
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
        if slow == fast {
            return true
        }
    }
    return false
}