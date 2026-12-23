/*
Brute Force

class Solution {
    fun uniquePathsWithObstacles(obstacleGrid: Array<IntArray>): Int {
        val m = obstacleGrid.size
        val n = obstacleGrid[0].size
        fun paths(i: Int, j: Int): Int {
            if (i >= m || j >= n || obstacleGrid[i][j] == 1) return 0
            if (i == m - 1 && j == n - 1) return 1
            return paths(i + 1, j) + paths(i, j + 1)
        }
        return paths(0, 0)
    }
}
*/

/*
Better Approach

class Solution {
    fun uniquePathsWithObstacles(obstacleGrid: Array<IntArray>): Int {
        val m = obstacleGrid.size
        val n = obstacleGrid[0].size
        val memo = Array(m) { IntArray(n) { -1 } }
        fun paths(i: Int, j: Int): Int {
            if (i >= m || j >= n || obstacleGrid[i][j] == 1) return 0
            if (i == m - 1 && j == n - 1) return 1
            if (memo[i][j] == -1) memo[i][j] = paths(i + 1, j) + paths(i, j + 1)
            return memo[i][j]
        }
        return paths(0, 0)
    }
}
*/

class Solution {
    fun uniquePathsWithObstacles(obstacleGrid: Array<IntArray>): Int {
        val n = obstacleGrid[0].size
        val dp = LongArray(n)
        dp[0] = 1
        for (row in obstacleGrid) {
            for (j in 0 until n) {
                if (row[j] == 1) dp[j] = 0
                else if (j > 0) dp[j] += dp[j - 1]
            }
        }
        return dp[n - 1].toInt()
    }
}
