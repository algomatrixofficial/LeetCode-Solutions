/*
Brute Force

class Solution {
    fun jump(nums: IntArray): Int {
        fun go(i: Int): Int {
            if (i >= nums.size - 1) return 0
            var best = 1000000000
            for (s in 1..nums[i]) best = minOf(best, 1 + go(i + s))
            return best
        }
        return go(0)
    }
}
*/

/*
Better Approach

class Solution {
    fun jump(nums: IntArray): Int {
        val n = nums.size
        val dp = IntArray(n) { 1000000000 }
        dp[n - 1] = 0
        for (i in n - 2 downTo 0) {
            var s = 1
            while (s <= nums[i] && i + s < n) {
                dp[i] = minOf(dp[i], 1 + dp[i + s])
                s++
            }
        }
        return dp[0]
    }
}
*/

class Solution {
    fun jump(nums: IntArray): Int {
        var jumps = 0
        var end = 0
        var far = 0
        for (i in 0 until nums.size - 1) {
            far = maxOf(far, i + nums[i])
            if (i == end) {
                jumps++
                end = far
            }
        }
        return jumps
    }
}
