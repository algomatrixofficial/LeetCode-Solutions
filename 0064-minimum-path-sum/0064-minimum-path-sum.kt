/*
Brute Force

class Solution {
    fun minPathSum(grid: Array<IntArray>): Int {
        val m = grid.size
        val n = grid[0].size
        fun best(i: Int, j: Int): Int {
            if (i == m - 1 && j == n - 1) return grid[i][j]
            if (i == m - 1) return grid[i][j] + best(i, j + 1)
            if (j == n - 1) return grid[i][j] + best(i + 1, j)
            return grid[i][j] + minOf(best(i + 1, j), best(i, j + 1))
        }
        return best(0, 0)
    }
}
*/

/*
Better Approach

class Solution {
    fun minPathSum(grid: Array<IntArray>): Int {
        val m = grid.size
        val n = grid[0].size
        val memo = Array(m) { IntArray(n) { -1 } }
        fun best(i: Int, j: Int): Int {
            if (i == m - 1 && j == n - 1) return grid[i][j]
            if (memo[i][j] != -1) return memo[i][j]
            val res = when {
                i == m - 1 -> grid[i][j] + best(i, j + 1)
                j == n - 1 -> grid[i][j] + best(i + 1, j)
                else -> grid[i][j] + minOf(best(i + 1, j), best(i, j + 1))
            }
            memo[i][j] = res
            return res
        }
        return best(0, 0)
    }
}
*/

class Solution {
    fun minPathSum(grid: Array<IntArray>): Int {
        val n = grid[0].size
        val dp = IntArray(n) { Int.MAX_VALUE }
        dp[0] = 0
        for (row in grid) {
            for (j in 0 until n) {
                val fromLeft = if (j > 0) dp[j - 1] else Int.MAX_VALUE
                dp[j] = row[j] + minOf(dp[j], fromLeft)
            }
        }
        return dp[n - 1]
    }
}
