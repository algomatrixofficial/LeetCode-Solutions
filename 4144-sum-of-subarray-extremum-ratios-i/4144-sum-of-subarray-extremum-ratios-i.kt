/*
Brute Force

class Solution {
    fun extremumRatioSum(nums: IntArray): Double {
        val n = nums.size
        var total = 0.0
        for (i in 0 until n)
            for (j in i until n) {
                var mx = nums[i]
                var mn = nums[i]
                for (k in i..j) {
                    mx = maxOf(mx, nums[k])
                    mn = minOf(mn, nums[k])
                }
                total += mx.toDouble() / mn
            }
        return total
    }
}
*/

class Solution {
    fun extremumRatioSum(nums: IntArray): Double {
        val n = nums.size
        var total = 0.0
        for (i in 0 until n) {
            var mx = nums[i]
            var mn = nums[i]
            for (j in i until n) {
                mx = maxOf(mx, nums[j])
                mn = minOf(mn, nums[j])
                total += mx.toDouble() / mn
            }
        }
        return total
    }
}
