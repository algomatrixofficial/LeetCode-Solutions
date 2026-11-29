/*
Brute Force

func reorderList(head *ListNode) {
    cur := head
    for cur != nil && cur.Next != nil && cur.Next.Next != nil {
        prev := cur
        for prev.Next.Next != nil {
            prev = prev.Next
        }
        last := prev.Next
        prev.Next = nil
        last.Next = cur.Next
        cur.Next = last
        cur = last.Next
    }
}
*/

/*
Better Approach

func reorderList(head *ListNode) {
    nodes := []*ListNode{}
    for p := head; p != nil; p = p.Next {
        nodes = append(nodes, p)
    }
    i, j := 0, len(nodes)-1
    for i < j {
        nodes[i].Next = nodes[j]
        i++
        if i == j {
            break
        }
        nodes[j].Next = nodes[i]
        j--
    }
    nodes[i].Next = nil
}
*/

func reorderList(head *ListNode) {
    slow, fast := head, head
    for fast.Next != nil && fast.Next.Next != nil {
        slow = slow.Next
        fast = fast.Next.Next
    }
    var prev *ListNode
    cur := slow.Next
    slow.Next = nil
    for cur != nil {
        nxt := cur.Next
        cur.Next = prev
        prev = cur
        cur = nxt
    }
    first, second := head, prev
    for second != nil {
        a, b := first.Next, second.Next
        first.Next = second
        second.Next = a
        first = a
        second = b
    }
}
