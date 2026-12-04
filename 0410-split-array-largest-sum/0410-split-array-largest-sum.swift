/*
Brute Force

class Solution {
    func splitArray(_ nums: [Int], _ k: Int) -> Int {
        let n = nums.count
        func solve(_ i: Int, _ k: Int) -> Int {
            if k == 1 { return nums[i...].reduce(0, +) }
            var best = Int.max, sum = 0
            for j in i...(n - k) {
                sum += nums[j]
                best = min(best, max(sum, solve(j + 1, k - 1)))
            }
            return best
        }
        return solve(0, k)
    }
}
*/

/*
Better Approach

class Solution {
    func splitArray(_ nums: [Int], _ k: Int) -> Int {
        let n = nums.count
        var pre = [Int](repeating: 0, count: n + 1)
        for i in 0..<n { pre[i + 1] = pre[i] + nums[i] }
        var dp = [[Int]](repeating: [Int](repeating: Int.max, count: n + 1), count: k + 1)
        dp[0][0] = 0
        for p in 1...k {
            for i in 1...n {
                for j in (p - 1)..<i where dp[p - 1][j] != Int.max {
                    dp[p][i] = min(dp[p][i], max(dp[p - 1][j], pre[i] - pre[j]))
                }
            }
        }
        return dp[k][n]
    }
}
*/

class Solution {
    func splitArray(_ nums: [Int], _ k: Int) -> Int {
        func canSplit(_ limit: Int) -> Bool {
            var parts = 1, sum = 0
            for x in nums {
                if sum + x > limit {
                    parts += 1
                    sum = 0
                }
                sum += x
            }
            return parts <= k
        }
        var lo = nums.max()!, hi = nums.reduce(0, +)
        while lo < hi {
            let mid = (lo + hi) / 2
            if canSplit(mid) { hi = mid } else { lo = mid + 1 }
        }
        return lo
    }
}
