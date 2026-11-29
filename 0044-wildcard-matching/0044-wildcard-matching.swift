/*
Brute Force

class Solution {
    func isMatch(_ s: String, _ p: String) -> Bool {
        let s = Array(s), p = Array(p)
        func go(_ i: Int, _ j: Int) -> Bool {
            if j == p.count { return i == s.count }
            if p[j] == "*" { return go(i, j + 1) || (i < s.count && go(i + 1, j)) }
            return i < s.count && (p[j] == "?" || p[j] == s[i]) && go(i + 1, j + 1)
        }
        return go(0, 0)
    }
}
*/

/*
Better Approach

class Solution {
    func isMatch(_ s: String, _ p: String) -> Bool {
        let s = Array(s), p = Array(p)
        let m = s.count, n = p.count
        var dp = [[Bool]](repeating: [Bool](repeating: false, count: n + 1), count: m + 1)
        dp[0][0] = true
        if n > 0 {
            for j in 1...n { dp[0][j] = dp[0][j - 1] && p[j - 1] == "*" }
        }
        if m > 0 && n > 0 {
            for i in 1...m {
                for j in 1...n {
                    if p[j - 1] == "*" { dp[i][j] = dp[i][j - 1] || dp[i - 1][j] }
                    else { dp[i][j] = dp[i - 1][j - 1] && (p[j - 1] == "?" || p[j - 1] == s[i - 1]) }
                }
            }
        }
        return dp[m][n]
    }
}
*/

class Solution {
    func isMatch(_ s: String, _ p: String) -> Bool {
        let s = Array(s), p = Array(p)
        var i = 0, j = 0, star = -1, mark = 0
        while i < s.count {
            if j < p.count && (p[j] == "?" || p[j] == s[i]) {
                i += 1
                j += 1
            } else if j < p.count && p[j] == "*" {
                star = j
                j += 1
                mark = i
            } else if star != -1 {
                j = star + 1
                mark += 1
                i = mark
            } else {
                return false
            }
        }
        while j < p.count && p[j] == "*" { j += 1 }
        return j == p.count
    }
}
