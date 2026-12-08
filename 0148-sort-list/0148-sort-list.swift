/*
Brute Force

class Solution {
    func sortList(_ head: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        var curr = head
        while let node = curr {
            let next = node.next
            var prev = dummy
            while let p = prev.next, p.val < node.val { prev = p }
            node.next = prev.next
            prev.next = node
            curr = next
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    func sortList(_ head: ListNode?) -> ListNode? {
        var values: [Int] = []
        var curr = head
        while let node = curr {
            values.append(node.val)
            curr = node.next
        }
        values.sort()
        curr = head
        var i = 0
        while let node = curr {
            node.val = values[i]
            i += 1
            curr = node.next
        }
        return head
    }
}
*/

class Solution {
    func sortList(_ head: ListNode?) -> ListNode? {
        guard let head = head, head.next != nil else { return head }
        let middle = findMiddle(head)
        var right = middle.next
        middle.next = nil
        let left = sortList(head)
        right = sortList(right)
        return merge(left, right)
    }

    func findMiddle(_ head: ListNode) -> ListNode {
        var slow = head
        var fast = head.next
        while let f = fast, let fn = f.next {
            slow = slow.next!
            fast = fn.next
        }
        return slow
    }

    func merge(_ a: ListNode?, _ b: ListNode?) -> ListNode? {
        var left = a, right = b
        let dummy = ListNode(0)
        var tail = dummy
        while let l = left, let r = right {
            if l.val <= r.val {
                tail.next = l
                left = l.next
            } else {
                tail.next = r
                right = r.next
            }
            tail = tail.next!
        }
        tail.next = left ?? right
        return dummy.next
    }
}