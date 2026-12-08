/*
Brute Force

func getIntersectionNode(headA, headB *ListNode) *ListNode {
    seen := map[*ListNode]bool{}
    for a := headA; a != nil; a = a.Next {
        seen[a] = true
    }
    for b := headB; b != nil; b = b.Next {
        if seen[b] {
            return b
        }
    }
    return nil
}
*/

/*
Better Approach

func getIntersectionNode(headA, headB *ListNode) *ListNode {
    lenA, lenB := length(headA), length(headB)
    a, b := headA, headB
    for lenA > lenB {
        a = a.Next
        lenA--
    }
    for lenB > lenA {
        b = b.Next
        lenB--
    }
    for a != b {
        a, b = a.Next, b.Next
    }
    return a
}

func length(node *ListNode) int {
    count := 0
    for ; node != nil; node = node.Next {
        count++
    }
    return count
}
*/

func getIntersectionNode(headA, headB *ListNode) *ListNode {
    a, b := headA, headB
    for a != b {
        if a == nil {
            a = headB
        } else {
            a = a.Next
        }
        if b == nil {
            b = headA
        } else {
            b = b.Next
        }
    }
    return a
}