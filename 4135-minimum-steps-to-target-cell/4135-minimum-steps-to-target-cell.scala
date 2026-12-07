/*
Brute Force

object Solution {
    val dr = Array(-1, 0, 1, 0)
    val dc = Array(0, 1, 0, -1)

    def bfs(grid: Array[Array[Int]], sr: Int, sc: Int, tr: Int, tc: Int): Int = {
        val m = grid.length
        val n = grid(0).length
        val dist = Array.fill(m, n)(-1)
        val q = scala.collection.mutable.Queue[(Int, Int)]()
        dist(sr)(sc) = 1
        q.enqueue((sr, sc))
        while (q.nonEmpty) {
            val (r, c) = q.dequeue()
            if (r == tr && c == tc) return dist(r)(c)
            for (d <- 0 until 4 if ((grid(r)(c) >> d) & 1) == 1) {
                val nr = r + dr(d)
                val nc = c + dc(d)
                if (nr >= 0 && nr < m && nc >= 0 && nc < n && dist(nr)(nc) == -1) {
                    dist(nr)(nc) = dist(r)(c) + 1
                    q.enqueue((nr, nc))
                }
            }
        }
        -1
    }

    def minStepsToTarget(grid: Array[Array[Int]], target: Array[Int]): Int = {
        val m = grid.length
        val n = grid(0).length
        var best = -1
        for (r <- 0 until m; c <- 0 until n) {
            val g = grid(r)(c)
            if ((r == 0 && (g & 1) != 0) || (c == n - 1 && (g & 2) != 0) || (r == m - 1 && (g & 4) != 0) || (c == 0 && (g & 8) != 0)) {
                val d = bfs(grid, r, c, target(0), target(1))
                if (d != -1 && (best == -1 || d < best)) best = d
            }
        }
        best
    }
}
*/

/*
Better Approach

object Solution {
    def minStepsToTarget(grid: Array[Array[Int]], target: Array[Int]): Int = {
        val m = grid.length
        val n = grid(0).length
        val dr = Array(-1, 0, 1, 0)
        val dc = Array(0, 1, 0, -1)
        val dist = Array.fill(m * n)(-1)
        val q = new Array[Int](m * n)
        var head = 0
        var tail = 0
        dist(target(0) * n + target(1)) = 0
        q(tail) = target(0) * n + target(1)
        tail += 1
        while (head < tail) {
            val cur = q(head)
            head += 1
            val r = cur / n
            val c = cur % n
            for (d <- 0 until 4 if ((grid(r)(c) >> d) & 1) == 1) {
                val nr = r + dr(d)
                val nc = c + dc(d)
                if (nr >= 0 && nr < m && nc >= 0 && nc < n && dist(nr * n + nc) == -1) {
                    dist(nr * n + nc) = dist(cur) + 1
                    q(tail) = nr * n + nc
                    tail += 1
                }
            }
        }
        var best = -1
        for (r <- 0 until m; c <- 0 until n) {
            val g = grid(r)(c)
            val d = dist(r * n + c)
            val entrance = (r == 0 && (g & 1) != 0) || (c == n - 1 && (g & 2) != 0) || (r == m - 1 && (g & 4) != 0) || (c == 0 && (g & 8) != 0)
            if (entrance && d != -1 && (best == -1 || d + 1 < best)) best = d + 1
        }
        best
    }
}
*/

object Solution {
    def minStepsToTarget(grid: Array[Array[Int]], target: Array[Int]): Int = {
        val m = grid.length
        val n = grid(0).length
        val dr = Array(-1, 0, 1, 0)
        val dc = Array(0, 1, 0, -1)
        val dist = Array.fill(m * n)(-1)
        val q = new Array[Int](m * n)
        var head = 0
        var tail = 0
        for (r <- 0 until m; c <- 0 until n) {
            val g = grid(r)(c)
            if ((r == 0 && (g & 1) != 0) || (c == n - 1 && (g & 2) != 0) || (r == m - 1 && (g & 4) != 0) || (c == 0 && (g & 8) != 0)) {
                dist(r * n + c) = 1
                q(tail) = r * n + c
                tail += 1
            }
        }
        val goal = target(0) * n + target(1)
        while (head < tail) {
            val cur = q(head)
            head += 1
            if (cur == goal) return dist(cur)
            val r = cur / n
            val c = cur % n
            var d = 0
            while (d < 4) {
                if (((grid(r)(c) >> d) & 1) == 1) {
                    val nr = r + dr(d)
                    val nc = c + dc(d)
                    if (nr >= 0 && nr < m && nc >= 0 && nc < n && dist(nr * n + nc) == -1) {
                        dist(nr * n + nc) = dist(cur) + 1
                        q(tail) = nr * n + nc
                        tail += 1
                    }
                }
                d += 1
            }
        }
        -1
    }
}
