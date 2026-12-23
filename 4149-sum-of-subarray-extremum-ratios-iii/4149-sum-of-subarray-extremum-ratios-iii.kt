/*
Brute Force

class Solution {
    fun extremumRatioSum(nums: IntArray): Long {
        val n = nums.size
        var total = 0L
        for (i in 0 until n) {
            var mx = nums[i]
            var mn = nums[i]
            for (j in i until n) {
                mx = maxOf(mx, nums[j])
                mn = minOf(mn, nums[j])
                total += mn / mx
            }
        }
        return total
    }
}
*/

class Solution {
    fun extremumRatioSum(nums: IntArray): Long {
        var total = 0L
        var run = 0L
        for (i in nums.indices) {
            run = if (i > 0 && nums[i] == nums[i - 1]) run + 1 else 1
            total += run
        }
        return total
    }
}
