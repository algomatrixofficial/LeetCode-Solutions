/*
Brute Force

func minFallingPathSum(matrix [][]int) int {
    n := len(matrix)
    var fall func(i, j int) int
    fall = func(i, j int) int {
        if j < 0 || j >= n {
            return math.MaxInt32
        }
        if i == n-1 {
            return matrix[i][j]
        }
        return matrix[i][j] + min(fall(i+1, j-1), fall(i+1, j), fall(i+1, j+1))
    }
    ans := math.MaxInt32
    for j := 0; j < n; j++ {
        ans = min(ans, fall(0, j))
    }
    return ans
}
*/

/*
Better Approach

func minFallingPathSum(matrix [][]int) int {
    n := len(matrix)
    memo := make([][]int, n)
    for i := range memo {
        memo[i] = make([]int, n)
        for j := range memo[i] {
            memo[i][j] = math.MinInt32
        }
    }
    var fall func(i, j int) int
    fall = func(i, j int) int {
        if j < 0 || j >= n {
            return math.MaxInt32
        }
        if i == n-1 {
            return matrix[i][j]
        }
        if memo[i][j] == math.MinInt32 {
            memo[i][j] = matrix[i][j] + min(fall(i+1, j-1), fall(i+1, j), fall(i+1, j+1))
        }
        return memo[i][j]
    }
    ans := math.MaxInt32
    for j := 0; j < n; j++ {
        ans = min(ans, fall(0, j))
    }
    return ans
}
*/

func minFallingPathSum(matrix [][]int) int {
    n := len(matrix)
    dp := append([]int{}, matrix[0]...)
    for i := 1; i < n; i++ {
        cur := make([]int, n)
        for j := 0; j < n; j++ {
            best := dp[j]
            if j > 0 {
                best = min(best, dp[j-1])
            }
            if j < n-1 {
                best = min(best, dp[j+1])
            }
            cur[j] = matrix[i][j] + best
        }
        dp = cur
    }
    ans := dp[0]
    for _, v := range dp {
        ans = min(ans, v)
    }
    return ans
}
