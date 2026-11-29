/*
Brute Force

func addTwoNumbers(l1 *ListNode, l2 *ListNode) *ListNode {
    a, b := []int{}, []int{}
    for p := l1; p != nil; p = p.Next {
        a = append(a, p.Val)
    }
    for p := l2; p != nil; p = p.Next {
        b = append(b, p.Val)
    }
    sum := []int{}
    carry := 0
    n := len(a)
    if len(b) > n {
        n = len(b)
    }
    for i := 0; i < n; i++ {
        s := carry
        if i < len(a) {
            s += a[i]
        }
        if i < len(b) {
            s += b[i]
        }
        sum = append(sum, s%10)
        carry = s / 10
    }
    if carry > 0 {
        sum = append(sum, carry)
    }
    dummy := &ListNode{}
    cur := dummy
    for _, d := range sum {
        cur.Next = &ListNode{Val: d}
        cur = cur.Next
    }
    return dummy.Next
}
*/

/*
Better Approach

func add(a, b *ListNode, carry int) *ListNode {
    if a == nil && b == nil && carry == 0 {
        return nil
    }
    s := carry
    var an, bn *ListNode
    if a != nil {
        s += a.Val
        an = a.Next
    }
    if b != nil {
        s += b.Val
        bn = b.Next
    }
    return &ListNode{Val: s % 10, Next: add(an, bn, s/10)}
}

func addTwoNumbers(l1 *ListNode, l2 *ListNode) *ListNode {
    return add(l1, l2, 0)
}
*/

func addTwoNumbers(l1 *ListNode, l2 *ListNode) *ListNode {
    dummy := &ListNode{}
    cur := dummy
    carry := 0
    for l1 != nil || l2 != nil || carry != 0 {
        s := carry
        if l1 != nil {
            s += l1.Val
            l1 = l1.Next
        }
        if l2 != nil {
            s += l2.Val
            l2 = l2.Next
        }
        cur.Next = &ListNode{Val: s % 10}
        cur = cur.Next
        carry = s / 10
    }
    return dummy.Next
}
