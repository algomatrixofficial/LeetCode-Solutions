/*
Brute Force

object Solution {
    def countSubarrays(nums: Array[Int]): Int = {
        val n = nums.length
        (0 until n).count(i => (i + 1 until n).exists(j => nums(j) == nums(i)))
    }
}
*/

object Solution {
    def countSubarrays(nums: Array[Int]): Int = {
        val seen = scala.collection.mutable.HashSet[Int]()
        var count = 0
        for (x <- nums) if (!seen.add(x)) count += 1
        count
    }
}
