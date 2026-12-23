/*
Brute Force

class Solution {
    fun go(ev: Array<IntArray>, tc: Array<IntArray>, dc: IntArray, i: Int, s: Int, run: Int): Long {
        if (i == ev.size) return 0L
        var best = Long.MIN_VALUE
        for (c in 0 until 3) {
            val pen = if (c == s) dc[c].toLong() * run else tc[s][c].toLong()
            best = maxOf(best, ev[i][c] - pen + go(ev, tc, dc, i + 1, c, if (c == s) run + 1 else 1))
        }
        return best
    }

    fun maxScore(events: Array<IntArray>, transitionCost: Array<IntArray>, decay: IntArray): Long =
        (0 until 3).maxOf { events[0][it] + go(events, transitionCost, decay, 1, it, 1) }
}
*/

class Solution {
    fun maxScore(events: Array<IntArray>, transitionCost: Array<IntArray>, decay: IntArray): Long {
        val n = events.size
        val best = Array(3) { LongArray(n + 2) }
        for (s in 0 until 3) best[s][1] = events[0][s].toLong()
        for (i in 1 until n) {
            val mx = LongArray(3) { p -> (1..i).maxOf { best[p][it] } }
            for (s in 0 until 3) {
                for (k in i downTo 1) best[s][k + 1] = best[s][k] - decay[s].toLong() * k + events[i][s]
                var sw = Long.MIN_VALUE
                for (p in 0 until 3) if (p != s) sw = maxOf(sw, mx[p] - transitionCost[p][s])
                best[s][1] = sw + events[i][s]
            }
        }
        return (0 until 3).maxOf { s -> (1..n).maxOf { best[s][it] } }
    }
}
