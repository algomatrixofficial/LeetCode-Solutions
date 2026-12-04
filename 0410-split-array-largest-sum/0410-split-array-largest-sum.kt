/*
Brute Force

class Solution {
    fun splitArray(nums: IntArray, k: Int): Int {
        val n = nums.size
        fun solve(i: Int, k: Int): Int {
            if (k == 1) return (i until n).sumOf { nums[it] }
            var best = Int.MAX_VALUE
            var sum = 0
            for (j in i..n - k) {
                sum += nums[j]
                best = minOf(best, maxOf(sum, solve(j + 1, k - 1)))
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
    fun splitArray(nums: IntArray, k: Int): Int {
        val n = nums.size
        val pre = LongArray(n + 1)
        for (i in 0 until n) pre[i + 1] = pre[i] + nums[i]
        val dp = Array(k + 1) { LongArray(n + 1) { Long.MAX_VALUE } }
        dp[0][0] = 0
        for (p in 1..k)
            for (i in 1..n)
                for (j in p - 1 until i)
                    if (dp[p - 1][j] != Long.MAX_VALUE) dp[p][i] = minOf(dp[p][i], maxOf(dp[p - 1][j], pre[i] - pre[j]))
        return dp[k][n].toInt()
    }
}
*/

class Solution {
    fun splitArray(nums: IntArray, k: Int): Int {
        fun canSplit(limit: Long): Boolean {
            var parts = 1
            var sum = 0L
            for (x in nums) {
                if (sum + x > limit) {
                    parts++
                    sum = 0
                }
                sum += x
            }
            return parts <= k
        }
        var lo = nums.max().toLong()
        var hi = nums.sumOf { it.toLong() }
        while (lo < hi) {
            val mid = lo + (hi - lo) / 2
            if (canSplit(mid)) hi = mid else lo = mid + 1
        }
        return lo.toInt()
    }
}
