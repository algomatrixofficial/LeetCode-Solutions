/*
Brute Force

class Solution {
    func minimumOneBitOperations(_ n: Int) -> Int {
        if n == 0 { return 0 }
        var limit = 1
        while limit <= n { limit <<= 1 }
        var dist = [Int](repeating: -1, count: limit)
        var q = [0]
        var head = 0
        dist[0] = 0
        while head < q.count {
            let x = q[head]
            head += 1
            if x == n { return dist[x] }
            var next = [x ^ 1]
            let low = x & -x
            if low != 0 && (low << 1) < limit { next.append(x ^ (low << 1)) }
            for y in next where dist[y] == -1 {
                dist[y] = dist[x] + 1
                q.append(y)
            }
        }
        return dist[n]
    }
}
*/

/*
Better Approach

class Solution {
    func minimumOneBitOperations(_ n: Int) -> Int {
        if n == 0 { return 0 }
        let b = Int.bitWidth - 1 - n.leadingZeroBitCount
        return ((1 << (b + 1)) - 1) - minimumOneBitOperations(n ^ (1 << b))
    }
}
*/

class Solution {
    func minimumOneBitOperations(_ n: Int) -> Int {
        var x = n, ans = 0
        while x != 0 {
            ans ^= x
            x >>= 1
        }
        return ans
    }
}
