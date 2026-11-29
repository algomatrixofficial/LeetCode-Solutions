/*
Brute Force

object Solution {
    def isMatch(s: String, p: String): Boolean = {
        def matchAt(i: Int, j: Int): Boolean = {
            if (j == p.length) return i == s.length
            val first = i < s.length && (p(j) == s(i) || p(j) == '.')
            if (j + 1 < p.length && p(j + 1) == '*') matchAt(i, j + 2) || (first && matchAt(i + 1, j))
            else first && matchAt(i + 1, j + 1)
        }
        matchAt(0, 0)
    }
}
*/

/*
Better Approach

object Solution {
    def isMatch(s: String, p: String): Boolean = {
        val memo = Array.fill(s.length + 1, p.length + 1)(0)
        def matchAt(i: Int, j: Int): Boolean = {
            if (memo(i)(j) != 0) return memo(i)(j) == 1
            val ans =
                if (j == p.length) i == s.length
                else {
                    val first = i < s.length && (p(j) == s(i) || p(j) == '.')
                    if (j + 1 < p.length && p(j + 1) == '*') matchAt(i, j + 2) || (first && matchAt(i + 1, j))
                    else first && matchAt(i + 1, j + 1)
                }
            memo(i)(j) = if (ans) 1 else 2
            ans
        }
        matchAt(0, 0)
    }
}
*/

object Solution {
    def isMatch(s: String, p: String): Boolean = {
        val m = s.length
        val n = p.length
        val dp = Array.fill(m + 1, n + 2)(false)
        dp(m)(n) = true
        for (i <- m to 0 by -1; j <- n - 1 to 0 by -1) {
            val first = i < m && (p(j) == s(i) || p(j) == '.')
            dp(i)(j) =
                if (j + 1 < n && p(j + 1) == '*') dp(i)(j + 2) || (first && dp(i + 1)(j))
                else first && dp(i + 1)(j + 1)
        }
        dp(0)(0)
    }
}
