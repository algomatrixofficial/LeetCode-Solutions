/*
Brute Force

class Solution {
    fun cherryPickup(grid: Array<IntArray>): Int {
        val m = grid.size
        val n = grid[0].size
        fun best(r: Int, c1: Int, c2: Int): Int {
            if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return Int.MIN_VALUE
            val here = if (c1 == c2) grid[r][c1] else grid[r][c1] + grid[r][c2]
            if (r == m - 1) return here
            var next = Int.MIN_VALUE
            for (d1 in -1..1)
                for (d2 in -1..1)
                    next = maxOf(next, best(r + 1, c1 + d1, c2 + d2))
            return here + next
        }
        return best(0, 0, n - 1)
    }
}
*/

/*
Better Approach

class Solution {
    fun cherryPickup(grid: Array<IntArray>): Int {
        val m = grid.size
        val n = grid[0].size
        val memo = Array(m) { Array(n) { IntArray(n) { -1 } } }
        fun best(r: Int, c1: Int, c2: Int): Int {
            if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return Int.MIN_VALUE
            if (memo[r][c1][c2] != -1) return memo[r][c1][c2]
            var res = if (c1 == c2) grid[r][c1] else grid[r][c1] + grid[r][c2]
            if (r < m - 1) {
                var next = Int.MIN_VALUE
                for (d1 in -1..1)
                    for (d2 in -1..1)
                        next = maxOf(next, best(r + 1, c1 + d1, c2 + d2))
                res += next
            }
            memo[r][c1][c2] = res
            return res
        }
        return best(0, 0, n - 1)
    }
}
*/

class Solution {
    fun cherryPickup(grid: Array<IntArray>): Int {
        val m = grid.size
        val n = grid[0].size
        var dp = Array(n) { IntArray(n) { Int.MIN_VALUE } }
        dp[0][n - 1] = grid[0][0] + if (n > 1) grid[0][n - 1] else 0
        for (r in 1 until m) {
            val nxt = Array(n) { IntArray(n) { Int.MIN_VALUE } }
            for (c1 in 0 until n) {
                for (c2 in 0 until n) {
                    var prev = Int.MIN_VALUE
                    for (p1 in c1 - 1..c1 + 1)
                        for (p2 in c2 - 1..c2 + 1)
                            if (p1 in 0 until n && p2 in 0 until n) prev = maxOf(prev, dp[p1][p2])
                    if (prev == Int.MIN_VALUE) continue
                    nxt[c1][c2] = prev + if (c1 == c2) grid[r][c1] else grid[r][c1] + grid[r][c2]
                }
            }
            dp = nxt
        }
        var ans = 0
        for (row in dp) for (v in row) ans = maxOf(ans, v)
        return ans
    }
}
