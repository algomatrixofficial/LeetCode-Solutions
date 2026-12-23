/*
Brute Force

func maximalSquare(matrix [][]byte) int {
    m, n := len(matrix), len(matrix[0])
    allOnes := func(i, j, k int) bool {
        for t := 0; t <= k; t++ {
            if matrix[i+k][j+t] != '1' || matrix[i+t][j+k] != '1' {
                return false
            }
        }
        return true
    }
    best := 0
    for i := 0; i < m; i++ {
        for j := 0; j < n; j++ {
            k := 0
            for i+k < m && j+k < n && allOnes(i, j, k) {
                k++
            }
            best = max(best, k)
        }
    }
    return best * best
}
*/

/*
Better Approach

func maximalSquare(matrix [][]byte) int {
    m, n := len(matrix), len(matrix[0])
    dp := make([][]int, m+1)
    for i := range dp {
        dp[i] = make([]int, n+1)
    }
    best := 0
    for i := 1; i <= m; i++ {
        for j := 1; j <= n; j++ {
            if matrix[i-1][j-1] == '1' {
                dp[i][j] = 1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1])
                best = max(best, dp[i][j])
            }
        }
    }
    return best * best
}
*/

func maximalSquare(matrix [][]byte) int {
    n := len(matrix[0])
    dp := make([]int, n+1)
    best := 0
    for _, row := range matrix {
        diag := 0
        for j := 1; j <= n; j++ {
            up := dp[j]
            if row[j-1] == '1' {
                dp[j] = 1 + min(up, dp[j-1], diag)
            } else {
                dp[j] = 0
            }
            best = max(best, dp[j])
            diag = up
        }
    }
    return best * best
}
