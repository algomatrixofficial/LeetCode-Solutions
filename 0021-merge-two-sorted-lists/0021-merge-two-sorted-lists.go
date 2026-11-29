/*
Brute Force

func mergeTwoLists(list1 *ListNode, list2 *ListNode) *ListNode {
    v := []int{}
    for p := list1; p != nil; p = p.Next {
        v = append(v, p.Val)
    }
    for p := list2; p != nil; p = p.Next {
        v = append(v, p.Val)
    }
    sort.Ints(v)
    dummy := &ListNode{}
    cur := dummy
    for _, x := range v {
        cur.Next = &ListNode{Val: x}
        cur = cur.Next
    }
    return dummy.Next
}
*/

/*
Better Approach

func mergeTwoLists(list1 *ListNode, list2 *ListNode) *ListNode {
    if list1 == nil {
        return list2
    }
    if list2 == nil {
        return list1
    }
    if list1.Val <= list2.Val {
        list1.Next = mergeTwoLists(list1.Next, list2)
        return list1
    }
    list2.Next = mergeTwoLists(list1, list2.Next)
    return list2
}
*/

func mergeTwoLists(list1 *ListNode, list2 *ListNode) *ListNode {
    dummy := &ListNode{}
    cur := dummy
    for list1 != nil && list2 != nil {
        if list1.Val <= list2.Val {
            cur.Next = list1
            list1 = list1.Next
        } else {
            cur.Next = list2
            list2 = list2.Next
        }
        cur = cur.Next
    }
    if list1 != nil {
        cur.Next = list1
    } else {
        cur.Next = list2
    }
    return dummy.Next
}
