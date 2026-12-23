/*
Brute Force

object Solution {
    val MOD = 1000000007L

    def go(nums: Array[Int], i: Int, prev: Int): Long = {
        if (i == nums.length) return 1L
        (1 to nums(i)).filter(v => i == 0 || math.abs(v - prev) <= 1).map(go(nums, i + 1, _)).sum % MOD
    }

    def countGoodArrays(nums: Array[Int]): Int = go(nums, 0, 0).toInt
}
*/

object Solution {
    def countGoodArrays(nums: Array[Int]): Int = {
        val MOD = 1000000007L
        var dp = new Array[Long](102)
        for (v <- 1 to nums(0)) dp(v) = 1
        for (i <- 1 until nums.length) {
            val nd = new Array[Long](102)
            for (v <- 1 to nums(i)) nd(v) = (dp(v - 1) + dp(v) + dp(v + 1)) % MOD
            dp = nd
        }
        (dp.sum % MOD).toInt
    }
}
