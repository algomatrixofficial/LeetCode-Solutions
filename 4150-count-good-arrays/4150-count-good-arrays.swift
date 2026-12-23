/*
Brute Force

class Solution {
    let MOD = 1_000_000_007

    func go(_ nums: [Int], _ i: Int, _ prev: Int) -> Int {
        if i == nums.count { return 1 }
        var total = 0
        for v in 1...nums[i] where i == 0 || abs(v - prev) <= 1 {
            total = (total + go(nums, i + 1, v)) % MOD
        }
        return total
    }

    func countGoodArrays(_ nums: [Int]) -> Int {
        return go(nums, 0, 0)
    }
}
*/

class Solution {
    func countGoodArrays(_ nums: [Int]) -> Int {
        let MOD = 1_000_000_007
        var dp = [Int](repeating: 0, count: 102)
        for v in 1...nums[0] { dp[v] = 1 }
        for i in 1..<max(nums.count, 1) {
            var nd = [Int](repeating: 0, count: 102)
            for v in 1...nums[i] { nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD }
            dp = nd
        }
        return dp.reduce(0) { ($0 + $1) % MOD }
    }
}
