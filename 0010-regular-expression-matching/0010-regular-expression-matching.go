/*
Brute Force

func isMatch(s string, p string) bool {
    var match func(i, j int) bool
    match = func(i, j int) bool {
        if j == len(p) {
            return i == len(s)
        }
        first := i < len(s) && (p[j] == s[i] || p[j] == '.')
        if j+1 < len(p) && p[j+1] == '*' {
            return match(i, j+2) || (first && match(i+1, j))
        }
        return first && match(i+1, j+1)
    }
    return match(0, 0)
}
*/

/*
Better Approach

func isMatch(s string, p string) bool {
    memo := make([][]int, len(s)+1)
    for i := range memo {
        memo[i] = make([]int, len(p)+1)
    }
    var match func(i, j int) bool
    match = func(i, j int) bool {
        if memo[i][j] != 0 {
            return memo[i][j] == 1
        }
        var ans bool
        if j == len(p) {
            ans = i == len(s)
        } else {
            first := i < len(s) && (p[j] == s[i] || p[j] == '.')
            if j+1 < len(p) && p[j+1] == '*' {
                ans = match(i, j+2) || (first && match(i+1, j))
            } else {
                ans = first && match(i+1, j+1)
            }
        }
        if ans {
            memo[i][j] = 1
        } else {
            memo[i][j] = 2
        }
        return ans
    }
    return match(0, 0)
}
*/

func isMatch(s string, p string) bool {
    m, n := len(s), len(p)
    dp := make([][]bool, m+1)
    for i := range dp {
        dp[i] = make([]bool, n+2)
    }
    dp[m][n] = true
    for i := m; i >= 0; i-- {
        for j := n - 1; j >= 0; j-- {
            first := i < m && (p[j] == s[i] || p[j] == '.')
            if j+1 < n && p[j+1] == '*' {
                dp[i][j] = dp[i][j+2] || (first && dp[i+1][j])
            } else {
                dp[i][j] = first && dp[i+1][j+1]
            }
        }
    }
    return dp[0][0]
}
