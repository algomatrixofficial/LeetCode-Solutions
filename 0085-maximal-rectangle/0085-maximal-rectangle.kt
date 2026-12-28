/*
Brute Force

class Solution {
    fun maximalRectangle(matrix: Array<CharArray>): Int {
        val m = matrix.size
        val n = matrix[0].size
        var best = 0
        for (r1 in 0 until m) for (c1 in 0 until n) for (r2 in r1 until m) for (c2 in c1 until n) {
            var ok = true
            for (r in r1..r2) for (c in c1..c2) if (matrix[r][c] == '0') ok = false
            if (ok) best = maxOf(best, (r2 - r1 + 1) * (c2 - c1 + 1))
        }
        return best
    }
}
*/

/*
Better Approach

class Solution {
    fun maximalRectangle(matrix: Array<CharArray>): Int {
        val m = matrix.size
        val n = matrix[0].size
        val width = Array(m) { IntArray(n) }
        for (r in 0 until m) for (c in 0 until n)
            if (matrix[r][c] == '1') width[r][c] = (if (c > 0) width[r][c - 1] else 0) + 1
        var best = 0
        for (r in 0 until m) for (c in 0 until n) {
            var w = Int.MAX_VALUE
            var k = r
            while (k >= 0 && width[k][c] > 0) {
                w = minOf(w, width[k][c])
                best = maxOf(best, w * (r - k + 1))
                k--
            }
        }
        return best
    }
}
*/

class Solution {
    fun maximalRectangle(matrix: Array<CharArray>): Int {
        val n = matrix[0].size
        val h = IntArray(n + 1)
        var best = 0
        for (row in matrix) {
            for (c in 0 until n) h[c] = if (row[c] == '1') h[c] + 1 else 0
            val st = java.util.ArrayDeque<Int>()
            for (i in 0..n) {
                while (st.isNotEmpty() && h[st.peek()] >= h[i]) {
                    val height = h[st.pop()]
                    val left = if (st.isEmpty()) -1 else st.peek()
                    best = maxOf(best, height * (i - left - 1))
                }
                st.push(i)
            }
        }
        return best
    }
}
