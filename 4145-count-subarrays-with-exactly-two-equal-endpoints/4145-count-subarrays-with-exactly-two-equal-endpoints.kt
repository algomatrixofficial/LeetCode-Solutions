/*
Brute Force

class Solution {
    fun countSubarrays(nums: IntArray): Int {
        val n = nums.size
        var count = 0
        for (i in 0 until n)
            for (j in i + 1 until n)
                if (nums[j] == nums[i]) {
                    count++
                    break
                }
        return count
    }
}
*/

class Solution {
    fun countSubarrays(nums: IntArray): Int {
        val seen = HashSet<Int>()
        var count = 0
        for (x in nums) if (!seen.add(x)) count++
        return count
    }
}
