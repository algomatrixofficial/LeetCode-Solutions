/*
Brute Force

object Solution {
    def splitArray(nums: Array[Int], k: Int): Int = {
        val n = nums.length
        def solve(i: Int, k: Int): Int = {
            if (k == 1) return nums.drop(i).sum
            var best = Int.MaxValue
            var sum = 0
            for (j <- i to n - k) {
                sum += nums(j)
                best = math.min(best, math.max(sum, solve(j + 1, k - 1)))
            }
            best
        }
        solve(0, k)
    }
}
*/

/*
Better Approach

object Solution {
    def splitArray(nums: Array[Int], k: Int): Int = {
        val n = nums.length
        val pre = nums.scanLeft(0L)(_ + _)
        val dp = Array.fill(k + 1, n + 1)(Long.MaxValue)
        dp(0)(0) = 0
        for (p <- 1 to k; i <- 1 to n; j <- p - 1 until i) {
            if (dp(p - 1)(j) != Long.MaxValue) dp(p)(i) = math.min(dp(p)(i), math.max(dp(p - 1)(j), pre(i) - pre(j)))
        }
        dp(k)(n).toInt
    }
}
*/

object Solution {
    def splitArray(nums: Array[Int], k: Int): Int = {
        def canSplit(limit: Long): Boolean = {
            var parts = 1
            var sum = 0L
            for (x <- nums) {
                if (sum + x > limit) {
                    parts += 1
                    sum = 0
                }
                sum += x
            }
            parts <= k
        }
        var lo = nums.max.toLong
        var hi = nums.map(_.toLong).sum
        while (lo < hi) {
            val mid = lo + (hi - lo) / 2
            if (canSplit(mid)) hi = mid else lo = mid + 1
        }
        lo.toInt
    }
}
