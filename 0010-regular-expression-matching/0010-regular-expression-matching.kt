/*
Brute Force

class Solution {
    fun isMatch(s: String, p: String): Boolean {
        fun match(i: Int, j: Int): Boolean {
            if (j == p.length) return i == s.length
            val first = i < s.length && (p[j] == s[i] || p[j] == '.')
            if (j + 1 < p.length && p[j + 1] == '*') return match(i, j + 2) || (first && match(i + 1, j))
            return first && match(i + 1, j + 1)
        }
        return match(0, 0)
    }
}
*/

/*
Better Approach

class Solution {
    fun isMatch(s: String, p: String): Boolean {
        val memo = Array(s.length + 1) { arrayOfNulls<Boolean>(p.length + 1) }
        fun match(i: Int, j: Int): Boolean {
            memo[i][j]?.let { return it }
            val ans = if (j == p.length) {
                i == s.length
            } else {
                val first = i < s.length && (p[j] == s[i] || p[j] == '.')
                if (j + 1 < p.length && p[j + 1] == '*') match(i, j + 2) || (first && match(i + 1, j))
                else first && match(i + 1, j + 1)
            }
            memo[i][j] = ans
            return ans
        }
        return match(0, 0)
    }
}
*/

class Solution {
    fun isMatch(s: String, p: String): Boolean {
        val m = s.length
        val n = p.length
        val dp = Array(m + 1) { BooleanArray(n + 2) }
        dp[m][n] = true
        for (i in m downTo 0) {
            for (j in n - 1 downTo 0) {
                val first = i < m && (p[j] == s[i] || p[j] == '.')
                dp[i][j] = if (j + 1 < n && p[j + 1] == '*') dp[i][j + 2] || (first && dp[i + 1][j])
                else first && dp[i + 1][j + 1]
            }
        }
        return dp[0][0]
    }
}
