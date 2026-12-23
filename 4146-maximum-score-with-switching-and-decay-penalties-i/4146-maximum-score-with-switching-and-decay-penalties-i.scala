/*
Brute Force

object Solution {
    def go(ev: Array[Array[Int]], tc: Array[Array[Int]], dc: Array[Int], i: Int, s: Int, run: Int): Long = {
        if (i == ev.length) return 0L
        (0 until 3).map { c =>
            val pen = if (c == s) dc(c).toLong * run else tc(s)(c).toLong
            ev(i)(c) - pen + go(ev, tc, dc, i + 1, c, if (c == s) run + 1 else 1)
        }.max
    }

    def maxScore(events: Array[Array[Int]], transitionCost: Array[Array[Int]], decay: Array[Int]): Long =
        (0 until 3).map(s => events(0)(s) + go(events, transitionCost, decay, 1, s, 1)).max
}
*/

object Solution {
    def maxScore(events: Array[Array[Int]], transitionCost: Array[Array[Int]], decay: Array[Int]): Long = {
        val n = events.length
        val best = Array.fill(3, n + 2)(0L)
        for (s <- 0 until 3) best(s)(1) = events(0)(s)
        for (i <- 1 until n) {
            val mx = Array.tabulate(3)(p => (1 to i).map(best(p)(_)).max)
            for (s <- 0 until 3) {
                for (k <- i to 1 by -1) best(s)(k + 1) = best(s)(k) - decay(s).toLong * k + events(i)(s)
                val sw = (0 until 3).filter(_ != s).map(p => mx(p) - transitionCost(p)(s)).max
                best(s)(1) = sw + events(i)(s)
            }
        }
        (0 until 3).map(s => (1 to n).map(best(s)(_)).max).max
    }
}
