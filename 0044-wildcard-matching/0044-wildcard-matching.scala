/*
Brute Force

object Solution {
    def isMatch(s: String, p: String): Boolean = {
        def go(i: Int, j: Int): Boolean = {
            if (j == p.length) return i == s.length
            if (p(j) == '*') go(i, j + 1) || (i < s.length && go(i + 1, j))
            else i < s.length && (p(j) == '?' || p(j) == s(i)) && go(i + 1, j + 1)
        }
        go(0, 0)
    }
}
*/

/*
Better Approach

object Solution {
    def isMatch(s: String, p: String): Boolean = {
        val m = s.length
        val n = p.length
        val dp = Array.fill(m + 1, n + 1)(false)
        dp(0)(0) = true
        for (j <- 1 to n) dp(0)(j) = dp(0)(j - 1) && p(j - 1) == '*'
        for (i <- 1 to m; j <- 1 to n) {
            dp(i)(j) =
                if (p(j - 1) == '*') dp(i)(j - 1) || dp(i - 1)(j)
                else dp(i - 1)(j - 1) && (p(j - 1) == '?' || p(j - 1) == s(i - 1))
        }
        dp(m)(n)
    }
}
*/

object Solution {
    def isMatch(s: String, p: String): Boolean = {
        var i = 0
        var j = 0
        var star = -1
        var mark = 0
        while (i < s.length) {
            if (j < p.length && (p(j) == '?' || p(j) == s(i))) {
                i += 1
                j += 1
            } else if (j < p.length && p(j) == '*') {
                star = j
                j += 1
                mark = i
            } else if (star != -1) {
                j = star + 1
                mark += 1
                i = mark
            } else {
                return false
            }
        }
        while (j < p.length && p(j) == '*') j += 1
        j == p.length
    }
}
