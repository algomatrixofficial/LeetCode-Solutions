/*
Brute Force

func isPalindrome(head *ListNode) bool {
    v := []int{}
    for p := head; p != nil; p = p.Next {
        v = append(v, p.Val)
    }
    for i, j := 0, len(v)-1; i < j; i, j = i+1, j-1 {
        if v[i] != v[j] {
            return false
        }
    }
    return true
}
*/

/*
Better Approach

func isPalindrome(head *ListNode) bool {
    st := []int{}
    for p := head; p != nil; p = p.Next {
        st = append(st, p.Val)
    }
    for p := head; p != nil; p = p.Next {
        if p.Val != st[len(st)-1] {
            return false
        }
        st = st[:len(st)-1]
    }
    return true
}
*/

func isPalindrome(head *ListNode) bool {
    slow, fast := head, head
    for fast != nil && fast.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
    }
    var prev *ListNode
    for slow != nil {
        nxt := slow.Next
        slow.Next = prev
        prev = slow
        slow = nxt
    }
    for a, b := head, prev; b != nil; a, b = a.Next, b.Next {
        if a.Val != b.Val {
            return false
        }
    }
    return true
}
