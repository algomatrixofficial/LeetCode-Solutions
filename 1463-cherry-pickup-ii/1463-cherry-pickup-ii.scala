/*
Brute Force

object Solution {
    def cherryPickup(grid: Array[Array[Int]]): Int = {
        val m = grid.length
        val n = grid(0).length
        def best(r: Int, c1: Int, c2: Int): Int = {
            if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) Int.MinValue / 2
            else {
                val here = if (c1 == c2) grid(r)(c1) else grid(r)(c1) + grid(r)(c2)
                if (r == m - 1) here
                else here + (for (d1 <- -1 to 1; d2 <- -1 to 1) yield best(r + 1, c1 + d1, c2 + d2)).max
            }
        }
        best(0, 0, n - 1)
    }
}
*/

/*
Better Approach

object Solution {
    def cherryPickup(grid: Array[Array[Int]]): Int = {
        val m = grid.length
        val n = grid(0).length
        val memo = Array.fill(m, n, n)(-1)
        def best(r: Int, c1: Int, c2: Int): Int = {
            if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) Int.MinValue / 2
            else {
                if (memo(r)(c1)(c2) == -1) {
                    val here = if (c1 == c2) grid(r)(c1) else grid(r)(c1) + grid(r)(c2)
                    memo(r)(c1)(c2) =
                        if (r == m - 1) here
                        else here + (for (d1 <- -1 to 1; d2 <- -1 to 1) yield best(r + 1, c1 + d1, c2 + d2)).max
                }
                memo(r)(c1)(c2)
            }
        }
        best(0, 0, n - 1)
    }
}
*/

object Solution {
    def cherryPickup(grid: Array[Array[Int]]): Int = {
        val m = grid.length
        val n = grid(0).length
        val neg = Int.MinValue / 2
        var dp = Array.fill(n, n)(neg)
        dp(0)(n - 1) = grid(0)(0) + (if (n > 1) grid(0)(n - 1) else 0)
        for (r <- 1 until m) {
            val nxt = Array.fill(n, n)(neg)
            for (c1 <- 0 until n; c2 <- 0 until n) {
                var prev = neg
                for (p1 <- math.max(0, c1 - 1) to math.min(n - 1, c1 + 1);
                     p2 <- math.max(0, c2 - 1) to math.min(n - 1, c2 + 1))
                    prev = math.max(prev, dp(p1)(p2))
                if (prev != neg)
                    nxt(c1)(c2) = prev + (if (c1 == c2) grid(r)(c1) else grid(r)(c1) + grid(r)(c2))
            }
            dp = nxt
        }
        math.max(0, dp.map(_.max).max)
    }
}
