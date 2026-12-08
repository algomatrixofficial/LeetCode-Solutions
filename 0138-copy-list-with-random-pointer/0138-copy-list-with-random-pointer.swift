/*
Brute Force

class Solution {
    func copyRandomList(_ head: Node?) -> Node? {
        guard let head = head else { return nil }
        let copyHead = Node(head.val)
        var tail = copyHead
        var curr = head.next
        while let node = curr {
            tail.next = Node(node.val)
            tail = tail.next!
            curr = node.next
        }
        var original: Node? = head
        var copy: Node? = copyHead
        while let node = original {
            if let random = node.random {
                var index = 0
                var walker = head
                while walker !== random {
                    walker = walker.next!
                    index += 1
                }
                var target = copyHead
                for _ in 0..<index { target = target.next! }
                copy!.random = target
            }
            original = node.next
            copy = copy!.next
        }
        return copyHead
    }
}
*/

/*
Better Approach

class Solution {
    func copyRandomList(_ head: Node?) -> Node? {
        var map: [ObjectIdentifier: Node] = [:]
        var curr = head
        while let node = curr {
            map[ObjectIdentifier(node)] = Node(node.val)
            curr = node.next
        }
        curr = head
        while let node = curr {
            let copy = map[ObjectIdentifier(node)]!
            if let next = node.next { copy.next = map[ObjectIdentifier(next)] }
            if let random = node.random { copy.random = map[ObjectIdentifier(random)] }
            curr = node.next
        }
        guard let head = head else { return nil }
        return map[ObjectIdentifier(head)]
    }
}
*/

class Solution {
    func copyRandomList(_ head: Node?) -> Node? {
        guard let head = head else { return nil }
        var curr: Node? = head
        while let node = curr {
            let copy = Node(node.val)
            copy.next = node.next
            node.next = copy
            curr = copy.next
        }
        curr = head
        while let node = curr {
            if let random = node.random { node.next!.random = random.next }
            curr = node.next!.next
        }
        let copyHead = head.next
        curr = head
        while let node = curr {
            let copy = node.next!
            node.next = copy.next
            if let next = copy.next { copy.next = next.next }
            curr = node.next
        }
        return copyHead
    }
}