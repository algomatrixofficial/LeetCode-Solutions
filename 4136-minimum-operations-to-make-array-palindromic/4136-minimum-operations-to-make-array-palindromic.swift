/*
Brute Force

class Solution {
    func minOperations(_ nums: [Int]) -> Int {
        var a = nums
        let n = a.count
        var ops = 0
        while true {
            var i = 0
            while i < n / 2 && a[i] == a[n - 1 - i] { i += 1 }
            if i == n / 2 { return ops }
            let x = a[i], y = a[n - 1 - i]
            a = a.map { $0 == x ? y : $0 }
            ops += 1
        }
    }
}
*/

/*
Better Approach

class Solution {
    func minOperations(_ nums: [Int]) -> Int {
        let n = nums.count
        var adj: [Int: [Int]] = [:]
        for i in 0..<(n / 2) {
            let x = nums[i], y = nums[n - 1 - i]
            if x == y { continue }
            adj[x, default: []].append(y)
            adj[y, default: []].append(x)
        }
        var seen = Set<Int>()
        var ops = 0
        for start in adj.keys where !seen.contains(start) {
            seen.insert(start)
            var stack = [start]
            var size = 0
            while let v = stack.popLast() {
                size += 1
                for w in adj[v]! where !seen.contains(w) {
                    seen.insert(w)
                    stack.append(w)
                }
            }
            ops += size - 1
        }
        return ops
    }
}
*/

class Solution {
    var parent: [Int: Int] = [:]

    func find(_ start: Int) -> Int {
        var x = start
        if parent[x] == nil { parent[x] = x }
        while parent[x]! != x {
            parent[x] = parent[parent[x]!]!
            x = parent[x]!
        }
        return x
    }

    func minOperations(_ nums: [Int]) -> Int {
        let n = nums.count
        var ops = 0
        for i in 0..<(n / 2) {
            let a = find(nums[i]), b = find(nums[n - 1 - i])
            if a != b {
                parent[a] = b
                ops += 1
            }
        }
        return ops
    }
}
