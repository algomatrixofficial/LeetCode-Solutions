/*
Brute Force

class Solution {
    fun isMatch(s: String, p: String): Boolean {
        fun go(i: Int, j: Int): Boolean {
            if (j == p.length) return i == s.length
            if (p[j] == '*') return go(i, j + 1) || (i < s.length && go(i + 1, j))
            return i < s.length && (p[j] == '?' || p[j] == s[i]) && go(i + 1, j + 1)
        }
        return go(0, 0)
    }
}
*/

/*
Better Approach

class Solution {
    fun isMatch(s: String, p: String): Boolean {
        val m = s.length
        val n = p.length
        val dp = Array(m + 1) { BooleanArray(n + 1) }
        dp[0][0] = true
        for (j in 1..n) dp[0][j] = dp[0][j - 1] && p[j - 1] == '*'
        for (i in 1..m) {
            for (j in 1..n) {
                dp[i][j] = if (p[j - 1] == '*') dp[i][j - 1] || dp[i - 1][j]
                else dp[i - 1][j - 1] && (p[j - 1] == '?' || p[j - 1] == s[i - 1])
            }
        }
        return dp[m][n]
    }
}
*/

class Solution {
    fun isMatch(s: String, p: String): Boolean {
        var i = 0
        var j = 0
        var star = -1
        var mark = 0
        while (i < s.length) {
            if (j < p.length && (p[j] == '?' || p[j] == s[i])) {
                i++
                j++
            } else if (j < p.length && p[j] == '*') {
                star = j
                j++
                mark = i
            } else if (star != -1) {
                j = star + 1
                mark++
                i = mark
            } else {
                return false
            }
        }
        while (j < p.length && p[j] == '*') j++
        return j == p.length
    }
}
