/*
Brute Force

class Solution {
    fun longestMirrorSubsequence(nums: IntArray): Int {
        val n = nums.size
        var best = 0
        for (mask in 1L until (1L shl n)) {
            val seq = (0 until n).filter { (mask shr it) and 1L == 1L }.map { nums[it] }
            val half = seq.size / 2
            if (seq.take(half).sum() == seq.takeLast(half).sum()) best = maxOf(best, seq.size)
        }
        return best
    }
}
*/

/*
Better Approach

class Solution {
    fun reach(nums: IntArray, from: Int, to: Int): Array<BooleanArray> {
        val dp = Array(26) { BooleanArray(1001) }
        dp[0][500] = true
        for (i in from until to) {
            val x = nums[i]
            for (k in 25 downTo 1)
                for (s in 0..1000)
                    if (dp[k - 1][s] && s + x in 0..1000) dp[k][s + x] = true
        }
        return dp
    }

    fun longestMirrorSubsequence(nums: IntArray): Int {
        val n = nums.size
        var best = 1
        for (b in 0..n) {
            val left = reach(nums, 0, b)
            val right = reach(nums, b, n)
            for (k in 1 until 26) if ((0..1000).any { left[k][it] && right[k][it] }) best = maxOf(best, 2 * k)
        }
        for (p in 0 until n) {
            val left = reach(nums, 0, p)
            val right = reach(nums, p + 1, n)
            for (k in 1 until 26) if ((0..1000).any { left[k][it] && right[k][it] }) best = maxOf(best, 2 * k + 1)
        }
        return best
    }
}
*/

class Solution {
    fun longestMirrorSubsequence(nums: IntArray): Int {
        val n = nums.size
        val pre = Array(n + 1) { Array(26) { BooleanArray(1001) } }
        val suf = Array(n + 1) { Array(26) { BooleanArray(1001) } }
        pre[0][0][500] = true
        suf[n][0][500] = true
        for (i in 0 until n) {
            val x = nums[i]
            for (k in 0 until 26)
                for (s in 0..1000)
                    pre[i + 1][k][s] = pre[i][k][s] || (k > 0 && s - x in 0..1000 && pre[i][k - 1][s - x])
        }
        for (i in n - 1 downTo 0) {
            val x = nums[i]
            for (k in 0 until 26)
                for (s in 0..1000)
                    suf[i][k][s] = suf[i + 1][k][s] || (k > 0 && s - x in 0..1000 && suf[i + 1][k - 1][s - x])
        }
        var best = 1
        for (b in 0..n)
            for (k in 1 until 26)
                if ((0..1000).any { pre[b][k][it] && suf[b][k][it] }) best = maxOf(best, 2 * k)
        for (p in 0 until n)
            for (k in 1 until 26)
                if ((0..1000).any { pre[p][k][it] && suf[p + 1][k][it] }) best = maxOf(best, 2 * k + 1)
        return best
    }
}
