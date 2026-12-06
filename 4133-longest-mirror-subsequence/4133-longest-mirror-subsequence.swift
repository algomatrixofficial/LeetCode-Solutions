/*
Brute Force

class Solution {
    func longestMirrorSubsequence(_ nums: [Int]) -> Int {
        let n = nums.count
        var best = 0
        for mask in 1..<(1 << n) {
            let seq = (0..<n).filter { mask >> $0 & 1 == 1 }.map { nums[$0] }
            let half = seq.count / 2
            if seq.prefix(half).reduce(0, +) == seq.suffix(half).reduce(0, +) {
                best = max(best, seq.count)
            }
        }
        return best
    }
}
*/

/*
Better Approach

class Solution {
    func reach(_ nums: [Int], _ from: Int, _ to: Int) -> [[Bool]] {
        var dp = [[Bool]](repeating: [Bool](repeating: false, count: 1001), count: 26)
        dp[0][500] = true
        for i in stride(from: from, to: to, by: 1) {
            let x = nums[i]
            for k in stride(from: 25, through: 1, by: -1) {
                for s in 0...1000 where dp[k - 1][s] && s + x >= 0 && s + x <= 1000 {
                    dp[k][s + x] = true
                }
            }
        }
        return dp
    }

    func longestMirrorSubsequence(_ nums: [Int]) -> Int {
        let n = nums.count
        var best = 1
        for b in 0...n {
            let left = reach(nums, 0, b), right = reach(nums, b, n)
            for k in 1..<26 where (0...1000).contains(where: { left[k][$0] && right[k][$0] }) {
                best = max(best, 2 * k)
            }
        }
        for p in 0..<n {
            let left = reach(nums, 0, p), right = reach(nums, p + 1, n)
            for k in 1..<26 where (0...1000).contains(where: { left[k][$0] && right[k][$0] }) {
                best = max(best, 2 * k + 1)
            }
        }
        return best
    }
}
*/

class Solution {
    func longestMirrorSubsequence(_ nums: [Int]) -> Int {
        let n = nums.count, w = 26 * 1001
        var pre = [Bool](repeating: false, count: (n + 1) * w)
        var suf = [Bool](repeating: false, count: (n + 1) * w)
        pre[500] = true
        suf[n * w + 500] = true
        for i in 0..<n {
            let x = nums[i], a = i * w, b = (i + 1) * w
            for k in 0..<26 {
                for s in 0...1000 {
                    let p = s - x
                    pre[b + k * 1001 + s] = pre[a + k * 1001 + s] || (k > 0 && p >= 0 && p <= 1000 && pre[a + (k - 1) * 1001 + p])
                }
            }
        }
        for i in stride(from: n - 1, through: 0, by: -1) {
            let x = nums[i], a = (i + 1) * w, b = i * w
            for k in 0..<26 {
                for s in 0...1000 {
                    let p = s - x
                    suf[b + k * 1001 + s] = suf[a + k * 1001 + s] || (k > 0 && p >= 0 && p <= 1000 && suf[a + (k - 1) * 1001 + p])
                }
            }
        }
        var best = 1
        for b in 0...n {
            for k in 1..<26 where (0...1000).contains(where: { pre[b * w + k * 1001 + $0] && suf[b * w + k * 1001 + $0] }) {
                best = max(best, 2 * k)
            }
        }
        for p in 0..<n {
            for k in 1..<26 where (0...1000).contains(where: { pre[p * w + k * 1001 + $0] && suf[(p + 1) * w + k * 1001 + $0] }) {
                best = max(best, 2 * k + 1)
            }
        }
        return best
    }
}
