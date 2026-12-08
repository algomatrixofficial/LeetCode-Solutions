/*
Brute Force

func copyRandomList(head *Node) *Node {
    if head == nil {
        return nil
    }
    copyHead := &Node{Val: head.Val}
    tail := copyHead
    for curr := head.Next; curr != nil; curr = curr.Next {
        tail.Next = &Node{Val: curr.Val}
        tail = tail.Next
    }
    for curr, copy := head, copyHead; curr != nil; curr, copy = curr.Next, copy.Next {
        if curr.Random == nil {
            continue
        }
        index := 0
        for walker := head; walker != curr.Random; walker = walker.Next {
            index++
        }
        target := copyHead
        for count := 1; count <= index; count++ {
            target = target.Next
        }
        copy.Random = target
    }
    return copyHead
}
*/

/*
Better Approach

func copyRandomList(head *Node) *Node {
    oldToNew := map[*Node]*Node{nil: nil}
    for curr := head; curr != nil; curr = curr.Next {
        oldToNew[curr] = &Node{Val: curr.Val}
    }
    for curr := head; curr != nil; curr = curr.Next {
        oldToNew[curr].Next = oldToNew[curr.Next]
        oldToNew[curr].Random = oldToNew[curr.Random]
    }
    return oldToNew[head]
}
*/

func copyRandomList(head *Node) *Node {
    if head == nil {
        return nil
    }
    for curr := head; curr != nil; {
        copy := &Node{Val: curr.Val, Next: curr.Next}
        curr.Next = copy
        curr = copy.Next
    }
    for curr := head; curr != nil; curr = curr.Next.Next {
        if curr.Random != nil {
            curr.Next.Random = curr.Random.Next
        }
    }
    copyHead := head.Next
    for curr := head; curr != nil; curr = curr.Next {
        copy := curr.Next
        curr.Next = copy.Next
        if copy.Next != nil {
            copy.Next = copy.Next.Next
        }
    }
    return copyHead
}