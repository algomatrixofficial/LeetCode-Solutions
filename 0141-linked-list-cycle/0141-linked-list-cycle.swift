/*
Brute Force

class Solution {
    func hasCycle(_ head: ListNode?) -> Bool {
        var curr = head
        while let node = curr {
            var check = head
            while true {
                if node.next === check { return true }
                if check === node { break }
                check = check?.next
            }
            curr = node.next
        }
        return false
    }
}
*/

/*
Better Approach

class Solution {
    func hasCycle(_ head: ListNode?) -> Bool {
        var visited = Set<ObjectIdentifier>()
        var curr = head
        while let node = curr {
            if !visited.insert(ObjectIdentifier(node)).inserted { return true }
            curr = node.next
        }
        return false
    }
}
*/

class Solution {
    func hasCycle(_ head: ListNode?) -> Bool {
        var slow = head
        var fast = head
        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
            if slow === fast { return true }
        }
        return false
    }
}