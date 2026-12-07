/*
Brute Force

class Solution {
    func sortArray(_ nums: [Int], _ pre: [Int], _ cost: [Int]) -> Int {
        let start = nums, goal = nums.sorted()
        var dist: [[Int]: Int] = [start: Int.max]
        var states = [start]
        var idx = 0
        while idx < states.count {
            for p in pre {
                let t = Array(states[idx][0..<p].reversed()) + states[idx][p...]
                if dist[t] == nil {
                    dist[t] = Int.max
                    states.append(t)
                }
            }
            idx += 1
        }
        if dist[goal] == nil { return -1 }
        dist[start] = 0
        var changed = true
        while changed {
            changed = false
            for s in states where dist[s]! != Int.max {
                for k in 0..<pre.count {
                    let t = Array(s[0..<pre[k]].reversed()) + s[pre[k]...]
                    if dist[s]! + cost[k] < dist[t]! {
                        dist[t] = dist[s]! + cost[k]
                        changed = true
                    }
                }
            }
        }
        return dist[goal]!
    }
}
*/

/*
Better Approach

class Solution {
    func sortArray(_ nums: [Int], _ pre: [Int], _ cost: [Int]) -> Int {
        let start = nums, goal = nums.sorted()
        var heap: [(Int, [Int])] = [(0, start)]
        func push(_ item: (Int, [Int])) {
            heap.append(item)
            var i = heap.count - 1
            while i > 0 {
                let p = (i - 1) / 2
                if heap[p].0 <= heap[i].0 { break }
                heap.swapAt(p, i)
                i = p
            }
        }
        func pop() -> (Int, [Int]) {
            let top = heap[0]
            let last = heap.removeLast()
            if !heap.isEmpty {
                heap[0] = last
                var i = 0
                while true {
                    let l = 2 * i + 1, r = l + 1
                    var m = i
                    if l < heap.count && heap[l].0 < heap[m].0 { m = l }
                    if r < heap.count && heap[r].0 < heap[m].0 { m = r }
                    if m == i { break }
                    heap.swapAt(m, i)
                    i = m
                }
            }
            return top
        }
        var dist: [[Int]: Int] = [start: 0]
        while !heap.isEmpty {
            let (d, s) = pop()
            if s == goal { return d }
            if d > dist[s]! { continue }
            for k in 0..<pre.count {
                let t = Array(s[0..<pre[k]].reversed()) + s[pre[k]...]
                let nd = d + cost[k]
                if nd < dist[t, default: Int.max] {
                    dist[t] = nd
                    push((nd, t))
                }
            }
        }
        return -1
    }
}
*/

class Solution {
    func flip(_ s: Int, _ p: Int) -> Int {
        let low = s & ((1 << (3 * p)) - 1)
        var res = s ^ low
        for i in 0..<p { res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i)) }
        return res
    }

    func sortArray(_ nums: [Int], _ pre: [Int], _ cost: [Int]) -> Int {
        var start = 0, goal = 0
        for (i, v) in nums.enumerated() {
            start |= v << (3 * i)
            goal |= i << (3 * i)
        }
        var heap: [(Int, Int)] = [(0, start)]
        func push(_ item: (Int, Int)) {
            heap.append(item)
            var i = heap.count - 1
            while i > 0 {
                let p = (i - 1) / 2
                if heap[p].0 <= heap[i].0 { break }
                heap.swapAt(p, i)
                i = p
            }
        }
        func pop() -> (Int, Int) {
            let top = heap[0]
            let last = heap.removeLast()
            if !heap.isEmpty {
                heap[0] = last
                var i = 0
                while true {
                    let l = 2 * i + 1, r = l + 1
                    var m = i
                    if l < heap.count && heap[l].0 < heap[m].0 { m = l }
                    if r < heap.count && heap[r].0 < heap[m].0 { m = r }
                    if m == i { break }
                    heap.swapAt(m, i)
                    i = m
                }
            }
            return top
        }
        var dist: [Int: Int] = [start: 0]
        while !heap.isEmpty {
            let (d, s) = pop()
            if s == goal { return d }
            if d > dist[s]! { continue }
            for k in 0..<pre.count {
                let t = flip(s, pre[k])
                let nd = d + cost[k]
                if nd < dist[t, default: Int.max] {
                    dist[t] = nd
                    push((nd, t))
                }
            }
        }
        return -1
    }
}
