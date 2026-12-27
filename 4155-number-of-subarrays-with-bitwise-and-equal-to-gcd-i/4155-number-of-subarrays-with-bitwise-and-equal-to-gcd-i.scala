/*
Brute Force

object Solution {
    def gcd(x: Int, y: Int): Int = if (y == 0) x else gcd(y, x % y)

    def countSubarrays(nums: Array[Int]): Long = {
        val n = nums.length
        var count = 0L
        for (i <- 0 until n) {
            var a = nums(i)
            var g = nums(i)
            for (j <- i until n) {
                a &= nums(j)
                g = gcd(g, nums(j))
                if (a == g) count += 1
            }
        }
        count
    }
}
*/

object Solution {
    def gcd(x: Int, y: Int): Int = if (y == 0) x else gcd(y, x % y)

    def countSubarrays(nums: Array[Int]): Long = {
        var groups = scala.collection.mutable.ArrayBuffer[Array[Int]]()
        var count = 0L
        for (j <- nums.indices) {
            val x = nums(j)
            val next = scala.collection.mutable.ArrayBuffer[Array[Int]]()
            for (gr <- groups) {
                val a = gr(0) & x
                val g = gcd(gr(1), x)
                if (next.nonEmpty && next.last(0) == a && next.last(1) == g) next.last(3) = gr(3)
                else next += Array(a, g, gr(2), gr(3))
            }
            if (next.nonEmpty && next.last(0) == x && next.last(1) == x) next.last(3) = j
            else next += Array(x, x, j, j)
            groups = next
            for (gr <- groups) if (gr(0) == gr(1)) count += gr(3) - gr(2) + 1
        }
        count
    }
}
