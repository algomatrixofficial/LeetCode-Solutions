/*
Brute Force

object Solution {
    def maximalSquare(matrix: Array[Array[Char]]): Int = {
        val m = matrix.length
        val n = matrix(0).length
        def allOnes(i: Int, j: Int, k: Int): Boolean =
            (0 to k).forall(t => matrix(i + k)(j + t) == '1' && matrix(i + t)(j + k) == '1')
        var best = 0
        for (i <- 0 until m; j <- 0 until n) {
            var k = 0
            while (i + k < m && j + k < n && allOnes(i, j, k)) k += 1
            best = math.max(best, k)
        }
        best * best
    }
}
*/

/*
Better Approach

object Solution {
    def maximalSquare(matrix: Array[Array[Char]]): Int = {
        val m = matrix.length
        val n = matrix(0).length
        val dp = Array.ofDim[Int](m + 1, n + 1)
        var best = 0
        for (i <- 1 to m; j <- 1 to n if matrix(i - 1)(j - 1) == '1') {
            dp(i)(j) = 1 + math.min(dp(i - 1)(j), math.min(dp(i)(j - 1), dp(i - 1)(j - 1)))
            best = math.max(best, dp(i)(j))
        }
        best * best
    }
}
*/

object Solution {
    def maximalSquare(matrix: Array[Array[Char]]): Int = {
        val n = matrix(0).length
        val dp = new Array[Int](n + 1)
        var best = 0
        for (row <- matrix) {
            var diag = 0
            for (j <- 1 to n) {
                val up = dp(j)
                dp(j) = if (row(j - 1) == '1') 1 + math.min(up, math.min(dp(j - 1), diag)) else 0
                best = math.max(best, dp(j))
                diag = up
            }
        }
        best * best
    }
}
