/*
Brute Force

func isMatch(s string, p string) bool {
    var gofn func(i, j int) bool
    gofn = func(i, j int) bool {
        if j == len(p) {
            return i == len(s)
        }
        if p[j] == '*' {
            return gofn(i, j+1) || (i < len(s) && gofn(i+1, j))
        }
        return i < len(s) && (p[j] == '?' || p[j] == s[i]) && gofn(i+1, j+1)
    }
    return gofn(0, 0)
}
*/

/*
Better Approach

func isMatch(s string, p string) bool {
    m, n := len(s), len(p)
    dp := make([][]bool, m+1)
    for i := range dp {
        dp[i] = make([]bool, n+1)
    }
    dp[0][0] = true
    for j := 1; j <= n; j++ {
        dp[0][j] = dp[0][j-1] && p[j-1] == '*'
    }
    for i := 1; i <= m; i++ {
        for j := 1; j <= n; j++ {
            if p[j-1] == '*' {
                dp[i][j] = dp[i][j-1] || dp[i-1][j]
            } else {
                dp[i][j] = dp[i-1][j-1] && (p[j-1] == '?' || p[j-1] == s[i-1])
            }
        }
    }
    return dp[m][n]
}
*/

func isMatch(s string, p string) bool {
    i, j, star, mark := 0, 0, -1, 0
    for i < len(s) {
        if j < len(p) && (p[j] == '?' || p[j] == s[i]) {
            i++
            j++
        } else if j < len(p) && p[j] == '*' {
            star = j
            j++
            mark = i
        } else if star != -1 {
            j = star + 1
            mark++
            i = mark
        } else {
            return false
        }
    }
    for j < len(p) && p[j] == '*' {
        j++
    }
    return j == len(p)
}
