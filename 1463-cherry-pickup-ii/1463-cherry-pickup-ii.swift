/*
Brute Force

class Solution {
    func cherryPickup(_ grid: [[Int]]) -> Int {
        let m = grid.count, n = grid[0].count
        func best(_ r: Int, _ c1: Int, _ c2: Int) -> Int {
            if c1 < 0 || c1 >= n || c2 < 0 || c2 >= n { return Int.min / 2 }
            let here = c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]
            if r == m - 1 { return here }
            var next = Int.min / 2
            for d1 in -1...1 {
                for d2 in -1...1 {
                    next = max(next, best(r + 1, c1 + d1, c2 + d2))
                }
            }
            return here + next
        }
        return best(0, 0, n - 1)
    }
}
*/

/*
Better Approach

class Solution {
    func cherryPickup(_ grid: [[Int]]) -> Int {
        let m = grid.count, n = grid[0].count
        var memo = [Int: Int]()
        func best(_ r: Int, _ c1: Int, _ c2: Int) -> Int {
            if c1 < 0 || c1 >= n || c2 < 0 || c2 >= n { return Int.min / 2 }
            let key = (r * n + c1) * n + c2
            if let v = memo[key] { return v }
            var res = c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]
            if r < m - 1 {
                var next = Int.min / 2
                for d1 in -1...1 {
                    for d2 in -1...1 {
                        next = max(next, best(r + 1, c1 + d1, c2 + d2))
                    }
                }
                res += next
            }
            memo[key] = res
            return res
        }
        return best(0, 0, n - 1)
    }
}
*/

class Solution {
    func cherryPickup(_ grid: [[Int]]) -> Int {
        let m = grid.count, n = grid[0].count
        let neg = Int.min / 2
        var dp = [[Int]](repeating: [Int](repeating: neg, count: n), count: n)
        dp[0][n - 1] = grid[0][0] + (n > 1 ? grid[0][n - 1] : 0)
        for r in 1..<m {
            var nxt = [[Int]](repeating: [Int](repeating: neg, count: n), count: n)
            for c1 in 0..<n {
                for c2 in 0..<n {
                    var prev = neg
                    for p1 in (c1 - 1)...(c1 + 1) where p1 >= 0 && p1 < n {
                        for p2 in (c2 - 1)...(c2 + 1) where p2 >= 0 && p2 < n {
                            prev = max(prev, dp[p1][p2])
                        }
                    }
                    if prev == neg { continue }
                    nxt[c1][c2] = prev + (c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2])
                }
            }
            dp = nxt
        }
        return max(0, dp.map { $0.max()! }.max()!)
    }
}
