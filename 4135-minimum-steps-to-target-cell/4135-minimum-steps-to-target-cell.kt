/*
Brute Force

class Solution {
    val dr = intArrayOf(-1, 0, 1, 0)
    val dc = intArrayOf(0, 1, 0, -1)

    fun bfs(grid: Array<IntArray>, sr: Int, sc: Int, tr: Int, tc: Int): Int {
        val m = grid.size
        val n = grid[0].size
        val dist = Array(m) { IntArray(n) { -1 } }
        val q = java.util.ArrayDeque<IntArray>()
        dist[sr][sc] = 1
        q.addLast(intArrayOf(sr, sc))
        while (q.isNotEmpty()) {
            val (r, c) = q.removeFirst()
            if (r == tr && c == tc) return dist[r][c]
            for (d in 0 until 4) {
                if (((grid[r][c] shr d) and 1) == 0) continue
                val nr = r + dr[d]
                val nc = c + dc[d]
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr][nc] != -1) continue
                dist[nr][nc] = dist[r][c] + 1
                q.addLast(intArrayOf(nr, nc))
            }
        }
        return -1
    }

    fun minStepsToTarget(grid: Array<IntArray>, target: IntArray): Int {
        val m = grid.size
        val n = grid[0].size
        var best = -1
        for (r in 0 until m)
            for (c in 0 until n) {
                val g = grid[r][c]
                if ((r == 0 && (g and 1) != 0) || (c == n - 1 && (g and 2) != 0) || (r == m - 1 && (g and 4) != 0) || (c == 0 && (g and 8) != 0)) {
                    val d = bfs(grid, r, c, target[0], target[1])
                    if (d != -1 && (best == -1 || d < best)) best = d
                }
            }
        return best
    }
}
*/

/*
Better Approach

class Solution {
    fun minStepsToTarget(grid: Array<IntArray>, target: IntArray): Int {
        val m = grid.size
        val n = grid[0].size
        val dr = intArrayOf(-1, 0, 1, 0)
        val dc = intArrayOf(0, 1, 0, -1)
        val dist = IntArray(m * n) { -1 }
        val q = IntArray(m * n)
        var head = 0
        var tail = 0
        dist[target[0] * n + target[1]] = 0
        q[tail++] = target[0] * n + target[1]
        while (head < tail) {
            val cur = q[head++]
            val r = cur / n
            val c = cur % n
            for (d in 0 until 4) {
                if (((grid[r][c] shr d) and 1) == 0) continue
                val nr = r + dr[d]
                val nc = c + dc[d]
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue
                dist[nr * n + nc] = dist[cur] + 1
                q[tail++] = nr * n + nc
            }
        }
        var best = -1
        for (r in 0 until m)
            for (c in 0 until n) {
                val g = grid[r][c]
                val d = dist[r * n + c]
                val entrance = (r == 0 && (g and 1) != 0) || (c == n - 1 && (g and 2) != 0) || (r == m - 1 && (g and 4) != 0) || (c == 0 && (g and 8) != 0)
                if (entrance && d != -1 && (best == -1 || d + 1 < best)) best = d + 1
            }
        return best
    }
}
*/

class Solution {
    fun minStepsToTarget(grid: Array<IntArray>, target: IntArray): Int {
        val m = grid.size
        val n = grid[0].size
        val dr = intArrayOf(-1, 0, 1, 0)
        val dc = intArrayOf(0, 1, 0, -1)
        val dist = IntArray(m * n) { -1 }
        val q = IntArray(m * n)
        var head = 0
        var tail = 0
        for (r in 0 until m)
            for (c in 0 until n) {
                val g = grid[r][c]
                if ((r == 0 && (g and 1) != 0) || (c == n - 1 && (g and 2) != 0) || (r == m - 1 && (g and 4) != 0) || (c == 0 && (g and 8) != 0)) {
                    dist[r * n + c] = 1
                    q[tail++] = r * n + c
                }
            }
        val goal = target[0] * n + target[1]
        while (head < tail) {
            val cur = q[head++]
            if (cur == goal) return dist[cur]
            val r = cur / n
            val c = cur % n
            for (d in 0 until 4) {
                if (((grid[r][c] shr d) and 1) == 0) continue
                val nr = r + dr[d]
                val nc = c + dc[d]
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue
                dist[nr * n + nc] = dist[cur] + 1
                q[tail++] = nr * n + nc
            }
        }
        return -1
    }
}
