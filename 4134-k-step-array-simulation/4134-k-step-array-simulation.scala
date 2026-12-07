/*
Brute Force

object Solution {
    def simulateArray(nums: Array[Int], k: Int): Array[Int] = {
        var a = nums.clone()
        val n = a.length
        for (_ <- 0 until k) {
            val updated = a.clone()
            for (i <- 0 until n) {
                if (i > 0 && a(i) > a(i - 1)) updated(i) += 1
                if (i < n - 1 && a(i) <= a(i + 1)) updated(i) -= 1
            }
            a = updated
        }
        a
    }
}
*/

/*
Better Approach

object Solution {
    def simulateArray(nums: Array[Int], k: Int): Array[Int] = {
        val n = nums.length
        var cur = nums.clone()
        var nxt = new Array[Int](n)
        for (_ <- 0 until k) {
            for (i <- 0 until n) {
                var d = 0
                if (i > 0 && cur(i) > cur(i - 1)) d += 1
                if (i < n - 1 && cur(i) <= cur(i + 1)) d -= 1
                nxt(i) = cur(i) + d
            }
            val t = cur; cur = nxt; nxt = t
        }
        cur
    }
}
*/

object Solution {
    def simulateArray(nums: Array[Int], k: Int): Array[Int] = {
        val a = nums.clone()
        val n = a.length
        for (_ <- 0 until k) {
            var prev = a(0)
            for (i <- 0 until n) {
                val cur = a(i)
                var d = 0
                if (i > 0 && cur > prev) d += 1
                if (i < n - 1 && cur <= a(i + 1)) d -= 1
                prev = cur
                a(i) = cur + d
            }
        }
        a
    }
}
