/*
Brute Force

class Solution {
    fun maximalSquare(matrix: Array<CharArray>): Int {
        val m = matrix.size
        val n = matrix[0].size
        fun allOnes(i: Int, j: Int, k: Int): Boolean {
            for (t in 0..k) {
                if (matrix[i + k][j + t] != '1' || matrix[i + t][j + k] != '1') return false
            }
            return true
        }
        var best = 0
        for (i in 0 until m) {
            for (j in 0 until n) {
                var k = 0
                while (i + k < m && j + k < n && allOnes(i, j, k)) k++
                best = maxOf(best, k)
            }
        }
        return best * best
    }
}
*/

/*
Better Approach

class Solution {
    fun maximalSquare(matrix: Array<CharArray>): Int {
        val m = matrix.size
        val n = matrix[0].size
        val dp = Array(m + 1) { IntArray(n + 1) }
        var best = 0
        for (i in 1..m) {
            for (j in 1..n) {
                if (matrix[i - 1][j - 1] == '1') {
                    dp[i][j] = 1 + minOf(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1])
                    best = maxOf(best, dp[i][j])
                }
            }
        }
        return best * best
    }
}
*/

class Solution {
    fun maximalSquare(matrix: Array<CharArray>): Int {
        val n = matrix[0].size
        val dp = IntArray(n + 1)
        var best = 0
        for (row in matrix) {
            var diag = 0
            for (j in 1..n) {
                val up = dp[j]
                dp[j] = if (row[j - 1] == '1') 1 + minOf(up, dp[j - 1], diag) else 0
                best = maxOf(best, dp[j])
                diag = up
            }
        }
        return best * best
    }
}
