/*
Brute Force

object Solution {
    def minPathSum(grid: Array[Array[Int]]): Int = {
        val m = grid.length
        val n = grid(0).length
        def best(i: Int, j: Int): Int = {
            if (i == m - 1 && j == n - 1) grid(i)(j)
            else if (i == m - 1) grid(i)(j) + best(i, j + 1)
            else if (j == n - 1) grid(i)(j) + best(i + 1, j)
            else grid(i)(j) + math.min(best(i + 1, j), best(i, j + 1))
        }
        best(0, 0)
    }
}
*/

/*
Better Approach

object Solution {
    def minPathSum(grid: Array[Array[Int]]): Int = {
        val m = grid.length
        val n = grid(0).length
        val memo = Array.fill(m, n)(-1)
        def best(i: Int, j: Int): Int = {
            if (i == m - 1 && j == n - 1) grid(i)(j)
            else {
                if (memo(i)(j) == -1) {
                    memo(i)(j) =
                        if (i == m - 1) grid(i)(j) + best(i, j + 1)
                        else if (j == n - 1) grid(i)(j) + best(i + 1, j)
                        else grid(i)(j) + math.min(best(i + 1, j), best(i, j + 1))
                }
                memo(i)(j)
            }
        }
        best(0, 0)
    }
}
*/

object Solution {
    def minPathSum(grid: Array[Array[Int]]): Int = {
        val n = grid(0).length
        val dp = Array.fill(n)(Int.MaxValue)
        dp(0) = 0
        for (row <- grid; j <- 0 until n) {
            val fromLeft = if (j > 0) dp(j - 1) else Int.MaxValue
            dp(j) = row(j) + math.min(dp(j), fromLeft)
        }
        dp(n - 1)
    }
}
