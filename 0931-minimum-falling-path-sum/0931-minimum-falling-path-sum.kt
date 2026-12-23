/*
Brute Force

class Solution {
    fun minFallingPathSum(matrix: Array<IntArray>): Int {
        val n = matrix.size
        fun fall(i: Int, j: Int): Int {
            if (j < 0 || j >= n) return Int.MAX_VALUE
            if (i == n - 1) return matrix[i][j]
            return matrix[i][j] + minOf(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1))
        }
        var ans = Int.MAX_VALUE
        for (j in 0 until n) ans = minOf(ans, fall(0, j))
        return ans
    }
}
*/

/*
Better Approach

class Solution {
    fun minFallingPathSum(matrix: Array<IntArray>): Int {
        val n = matrix.size
        val memo = Array(n) { arrayOfNulls<Int>(n) }
        fun fall(i: Int, j: Int): Int {
            if (j < 0 || j >= n) return Int.MAX_VALUE
            if (i == n - 1) return matrix[i][j]
            memo[i][j]?.let { return it }
            val res = matrix[i][j] + minOf(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1))
            memo[i][j] = res
            return res
        }
        var ans = Int.MAX_VALUE
        for (j in 0 until n) ans = minOf(ans, fall(0, j))
        return ans
    }
}
*/

class Solution {
    fun minFallingPathSum(matrix: Array<IntArray>): Int {
        val n = matrix.size
        var dp = matrix[0].copyOf()
        for (i in 1 until n) {
            val cur = IntArray(n)
            for (j in 0 until n) {
                var best = dp[j]
                if (j > 0) best = minOf(best, dp[j - 1])
                if (j < n - 1) best = minOf(best, dp[j + 1])
                cur[j] = matrix[i][j] + best
            }
            dp = cur
        }
        var ans = dp[0]
        for (v in dp) ans = minOf(ans, v)
        return ans
    }
}
