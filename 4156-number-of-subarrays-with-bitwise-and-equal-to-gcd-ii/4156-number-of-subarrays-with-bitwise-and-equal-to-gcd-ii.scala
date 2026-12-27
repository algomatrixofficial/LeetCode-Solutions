/*
Brute Force

object Solution {
    def gcd(x: Int, y: Int): Int = if (y == 0) x else gcd(y, x % y)

    def countSubarrays(nums: Array[Int], queries: Array[Array[Int]]): Array[Long] = {
        queries.map { q =>
            var count = 0L
            for (i <- q(0) to q(1)) {
                var a = nums(i)
                var g = nums(i)
                for (j <- i to q(1)) {
                    a &= nums(j)
                    g = gcd(g, nums(j))
                    if (a == g) count += 1
                }
            }
            count
        }
    }
}
*/

object Solution {
    def gcd(x: Int, y: Int): Int = if (y == 0) x else gcd(y, x % y)

    def countSubarrays(nums: Array[Int], queries: Array[Array[Int]]): Array[Long] = {
        val n = nums.length
        val b1 = new Array[Long](n + 2)
        val b2 = new Array[Long](n + 2)
        def add(b: Array[Long], idx: Int, v: Long): Unit = {
            var i = idx + 1
            while (i <= n + 1) {
                b(i) += v
                i += i & -i
            }
        }
        def prefixSum(idx: Int): Long = {
            if (idx < 0) return 0L
            var s1 = 0L
            var s2 = 0L
            var i = idx + 1
            while (i > 0) {
                s1 += b1(i)
                s2 += b2(i)
                i -= i & -i
            }
            s1 * (idx + 1) - s2
        }
        val byRight = Array.fill(n)(scala.collection.mutable.ArrayBuffer[Int]())
        for (k <- queries.indices) byRight(queries(k)(1)) += k
        val ans = new Array[Long](queries.length)
        var groups = scala.collection.mutable.ArrayBuffer[Array[Int]]()
        for (j <- 0 until n) {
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
            for (gr <- groups) {
                if (gr(0) == gr(1)) {
                    add(b1, gr(2), 1L)
                    add(b1, gr(3) + 1, -1L)
                    add(b2, gr(2), gr(2).toLong)
                    add(b2, gr(3) + 1, -(gr(3) + 1).toLong)
                }
            }
            for (k <- byRight(j)) ans(k) = prefixSum(j) - prefixSum(queries(k)(0) - 1)
        }
        ans
    }
}
