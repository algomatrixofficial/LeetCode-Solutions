/*
Brute Force

class Solution {
    val MOD = 1_000_000_007L

    fun go(nums: IntArray, i: Int, prev: Int): Long {
        if (i == nums.size) return 1L
        var total = 0L
        for (v in 1..nums[i])
            if (i == 0 || Math.abs(v - prev) <= 1) total = (total + go(nums, i + 1, v)) % MOD
        return total
    }

    fun countGoodArrays(nums: IntArray): Int = go(nums, 0, 0).toInt()
}
*/

class Solution {
    fun countGoodArrays(nums: IntArray): Int {
        val MOD = 1_000_000_007L
        var dp = LongArray(102)
        for (v in 1..nums[0]) dp[v] = 1
        for (i in 1 until nums.size) {
            val nd = LongArray(102)
            for (v in 1..nums[i]) nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD
            dp = nd
        }
        return (dp.sum() % MOD).toInt()
    }
}
