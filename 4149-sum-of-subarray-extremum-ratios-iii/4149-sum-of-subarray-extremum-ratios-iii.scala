/*
Brute Force

object Solution {
    def extremumRatioSum(nums: Array[Int]): Long = {
        val n = nums.length
        var total = 0L
        for (i <- 0 until n) {
            var mx = nums(i)
            var mn = nums(i)
            for (j <- i until n) {
                mx = math.max(mx, nums(j))
                mn = math.min(mn, nums(j))
                total += mn / mx
            }
        }
        total
    }
}
*/

object Solution {
    def extremumRatioSum(nums: Array[Int]): Long = {
        var total = 0L
        var run = 0L
        for (i <- nums.indices) {
            run = if (i > 0 && nums(i) == nums(i - 1)) run + 1 else 1
            total += run
        }
        total
    }
}
