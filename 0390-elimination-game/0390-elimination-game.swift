/*
Brute Force

class Solution {
    func lastRemaining(_ n: Int) -> Int {
        var v = Array(1...n)
        var left = true
        while v.count > 1 {
            let start = left || v.count % 2 == 1 ? 1 : 0
            v = stride(from: start, to: v.count, by: 2).map { v[$0] }
            left.toggle()
        }
        return v[0]
    }
}
*/

/*
Better Approach

class Solution {
    func lastRemaining(_ n: Int) -> Int {
        if n == 1 { return 1 }
        return 2 * (n / 2 + 1 - lastRemaining(n / 2))
    }
}
*/

class Solution {
    func lastRemaining(_ n: Int) -> Int {
        var head = 1, step = 1, remaining = n, left = true
        while remaining > 1 {
            if left || remaining % 2 == 1 { head += step }
            remaining /= 2
            step *= 2
            left.toggle()
        }
        return head
    }
}
