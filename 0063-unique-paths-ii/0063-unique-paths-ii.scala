/*
Brute Force

object Solution {
    def uniquePathsWithObstacles(obstacleGrid: Array[Array[Int]]): Int = {
        val m = obstacleGrid.length
        val n = obstacleGrid(0).length
        def paths(i: Int, j: Int): Int = {
            if (i >= m || j >= n || obstacleGrid(i)(j) == 1) 0
            else if (i == m - 1 && j == n - 1) 1
            else paths(i + 1, j) + paths(i, j + 1)
        }
        paths(0, 0)
    }
}
*/

/*
Better Approach

object Solution {
    def uniquePathsWithObstacles(obstacleGrid: Array[Array[Int]]): Int = {
        val m = obstacleGrid.length
        val n = obstacleGrid(0).length
        val memo = Array.fill(m, n)(-1)
        def paths(i: Int, j: Int): Int = {
            if (i >= m || j >= n || obstacleGrid(i)(j) == 1) 0
            else if (i == m - 1 && j == n - 1) 1
            else {
                if (memo(i)(j) == -1) memo(i)(j) = paths(i + 1, j) + paths(i, j + 1)
                memo(i)(j)
            }
        }
        paths(0, 0)
    }
}
*/

object Solution {
    def uniquePathsWithObstacles(obstacleGrid: Array[Array[Int]]): Int = {
        val n = obstacleGrid(0).length
        val dp = new Array[Long](n)
        dp(0) = 1
        for (row <- obstacleGrid; j <- 0 until n) {
            if (row(j) == 1) dp(j) = 0
            else if (j > 0) dp(j) += dp(j - 1)
        }
        dp(n - 1).toInt
    }
}
