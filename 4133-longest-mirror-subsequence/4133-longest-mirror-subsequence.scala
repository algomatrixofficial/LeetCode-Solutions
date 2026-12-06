/*
Brute Force

object Solution {
    def longestMirrorSubsequence(nums: Array[Int]): Int = {
        val n = nums.length
        var best = 0
        for (mask <- 1L until (1L << n)) {
            val seq = (0 until n).filter(i => (mask >> i & 1L) == 1L).map(nums(_))
            val half = seq.length / 2
            if (seq.take(half).sum == seq.takeRight(half).sum) best = math.max(best, seq.length)
        }
        best
    }
}
*/

/*
Better Approach

object Solution {
    def reach(nums: Array[Int], from: Int, to: Int): Array[Array[Boolean]] = {
        val dp = Array.ofDim[Boolean](26, 1001)
        dp(0)(500) = true
        for (i <- from until to) {
            val x = nums(i)
            for (k <- 25 to 1 by -1; s <- 0 to 1000)
                if (dp(k - 1)(s) && s + x >= 0 && s + x <= 1000) dp(k)(s + x) = true
        }
        dp
    }

    def longestMirrorSubsequence(nums: Array[Int]): Int = {
        val n = nums.length
        var best = 1
        for (b <- 0 to n) {
            val left = reach(nums, 0, b)
            val right = reach(nums, b, n)
            for (k <- 1 until 26) if ((0 to 1000).exists(s => left(k)(s) && right(k)(s))) best = math.max(best, 2 * k)
        }
        for (p <- 0 until n) {
            val left = reach(nums, 0, p)
            val right = reach(nums, p + 1, n)
            for (k <- 1 until 26) if ((0 to 1000).exists(s => left(k)(s) && right(k)(s))) best = math.max(best, 2 * k + 1)
        }
        best
    }
}
*/

object Solution {
    def longestMirrorSubsequence(nums: Array[Int]): Int = {
        val n = nums.length
        val K = n / 2 + 1
        val pre = Array.ofDim[Boolean](n + 1, K, 1001)
        val suf = Array.ofDim[Boolean](n + 1, K, 1001)
        pre(0)(0)(500) = true
        suf(n)(0)(500) = true
        for (i <- 0 until n) {
            val x = nums(i)
            for (k <- 0 until K) {
                val cur = pre(i + 1)(k)
                System.arraycopy(pre(i)(k), 0, cur, 0, 1001)
                if (k > 0) {
                    val prev = pre(i)(k - 1)
                    var s = 500 - 20 * (k - 1)
                    while (s <= 500 + 20 * (k - 1)) {
                        if (prev(s)) cur(s + x) = true
                        s += 1
                    }
                }
            }
        }
        for (i <- n - 1 to 0 by -1) {
            val x = nums(i)
            for (k <- 0 until K) {
                val cur = suf(i)(k)
                System.arraycopy(suf(i + 1)(k), 0, cur, 0, 1001)
                if (k > 0) {
                    val prev = suf(i + 1)(k - 1)
                    var s = 500 - 20 * (k - 1)
                    while (s <= 500 + 20 * (k - 1)) {
                        if (prev(s)) cur(s + x) = true
                        s += 1
                    }
                }
            }
        }
        var best = 1
        for (b <- 0 to n; k <- 1 until K)
            if ((500 - 20 * k to 500 + 20 * k).exists(s => pre(b)(k)(s) && suf(b)(k)(s))) best = math.max(best, 2 * k)
        for (p <- 0 until n; k <- 1 until K)
            if ((500 - 20 * k to 500 + 20 * k).exists(s => pre(p)(k)(s) && suf(p + 1)(k)(s))) best = math.max(best, 2 * k + 1)
        best
    }
}
