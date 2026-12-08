/*
Brute Force

class Solution {
    func detectCycle(_ head: ListNode?) -> ListNode? {
        var curr = head
        while let node = curr {
            var check = head
            while true {
                if node.next === check { return check }
                if check === node { break }
                check = check?.next
            }
            curr = node.next
        }
        return nil
    }
}
*/

/*
Better Approach

class Solution {
    func detectCycle(_ head: ListNode?) -> ListNode? {
        var visited = Set<ObjectIdentifier>()
        var curr = head
        while let node = curr {
            if !visited.insert(ObjectIdentifier(node)).inserted { return node }
            curr = node.next
        }
        return nil
    }
}
*/

class Solution {
    func detectCycle(_ head: ListNode?) -> ListNode? {
        var slow = head
        var fast = head
        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
            if slow === fast {
                slow = head
                while slow !== fast {
                    slow = slow?.next
                    fast = fast?.next
                }
                return slow
            }
        }
        return nil
    }
}