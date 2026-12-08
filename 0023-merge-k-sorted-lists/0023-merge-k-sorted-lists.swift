/*
Brute Force

class Solution {
    func mergeKLists(_ lists: [ListNode?]) -> ListNode? {
        var values: [Int] = []
        for head in lists {
            var curr = head
            while let node = curr {
                values.append(node.val)
                curr = node.next
            }
        }
        values.sort()
        let dummy = ListNode(0)
        var tail = dummy
        for val in values {
            tail.next = ListNode(val)
            tail = tail.next!
        }
        return dummy.next
    }
}
*/

/*
Better Approach

class Solution {
    func mergeKLists(_ lists: [ListNode?]) -> ListNode? {
        var result: ListNode? = nil
        for head in lists { result = mergeTwo(result, head) }
        return result
    }

    func mergeTwo(_ a: ListNode?, _ b: ListNode?) -> ListNode? {
        var first = a, second = b
        let dummy = ListNode(0)
        var tail = dummy
        while let f = first, let s = second {
            if f.val <= s.val {
                tail.next = f
                first = f.next
            } else {
                tail.next = s
                second = s.next
            }
            tail = tail.next!
        }
        tail.next = first ?? second
        return dummy.next
    }
}
*/

class Solution {
    func mergeKLists(_ lists: [ListNode?]) -> ListNode? {
        var heap: [ListNode] = []
        func push(_ node: ListNode) {
            heap.append(node)
            var i = heap.count - 1
            while i > 0 {
                let parent = (i - 1) / 2
                if heap[parent].val <= heap[i].val { break }
                heap.swapAt(parent, i)
                i = parent
            }
        }
        func pop() -> ListNode {
            let top = heap[0]
            let last = heap.removeLast()
            if !heap.isEmpty {
                heap[0] = last
                var i = 0
                while true {
                    let left = 2 * i + 1, right = left + 1
                    var smallest = i
                    if left < heap.count && heap[left].val < heap[smallest].val { smallest = left }
                    if right < heap.count && heap[right].val < heap[smallest].val { smallest = right }
                    if smallest == i { break }
                    heap.swapAt(smallest, i)
                    i = smallest
                }
            }
            return top
        }
        for head in lists {
            if let head = head { push(head) }
        }
        let dummy = ListNode(0)
        var tail = dummy
        while !heap.isEmpty {
            let smallest = pop()
            tail.next = smallest
            tail = smallest
            if let next = smallest.next { push(next) }
        }
        return dummy.next
    }
}