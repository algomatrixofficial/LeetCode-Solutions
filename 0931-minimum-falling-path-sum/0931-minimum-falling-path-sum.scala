/*
Brute Force

object Solution {
    def minFallingPathSum(matrix: Array[Array[Int]]): Int = {
        val n = matrix.length
        def fall(i: Int, j: Int): Int = {
            if (j < 0 || j >= n) Int.MaxValue
            else if (i == n - 1) matrix(i)(j)
            else matrix(i)(j) + Seq(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1)).min
        }
        (0 until n).map(fall(0, _)).min
    }
}
*/

/*
Better Approach

object Solution {
    def minFallingPathSum(matrix: Array[Array[Int]]): Int = {
        val n = matrix.length
        val memo = Array.fill(n, n)(Int.MinValue)
        def fall(i: Int, j: Int): Int = {
            if (j < 0 || j >= n) Int.MaxValue
            else if (i == n - 1) matrix(i)(j)
            else {
                if (memo(i)(j) == Int.MinValue)
                    memo(i)(j) = matrix(i)(j) + Seq(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1)).min
                memo(i)(j)
            }
        }
        (0 until n).map(fall(0, _)).min
    }
}
*/

object Solution {
    def minFallingPathSum(matrix: Array[Array[Int]]): Int = {
        val n = matrix.length
        var dp = matrix(0).clone()
        for (i <- 1 until n) {
            val cur = new Array[Int](n)
            for (j <- 0 until n) {
                var best = dp(j)
                if (j > 0) best = math.min(best, dp(j - 1))
                if (j < n - 1) best = math.min(best, dp(j + 1))
                cur(j) = matrix(i)(j) + best
            }
            dp = cur
        }
        dp.min
    }
}
