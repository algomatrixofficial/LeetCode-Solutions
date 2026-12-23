/*
Brute Force

func minPathSum(grid [][]int) int {
    m, n := len(grid), len(grid[0])
    var best func(i, j int) int
    best = func(i, j int) int {
        if i == m-1 && j == n-1 {
            return grid[i][j]
        }
        if i == m-1 {
            return grid[i][j] + best(i, j+1)
        }
        if j == n-1 {
            return grid[i][j] + best(i+1, j)
        }
        return grid[i][j] + min(best(i+1, j), best(i, j+1))
    }
    return best(0, 0)
}
*/

/*
Better Approach

func minPathSum(grid [][]int) int {
    m, n := len(grid), len(grid[0])
    memo := make([][]int, m)
    for i := range memo {
        memo[i] = make([]int, n)
        for j := range memo[i] {
            memo[i][j] = -1
        }
    }
    var best func(i, j int) int
    best = func(i, j int) int {
        if i == m-1 && j == n-1 {
            return grid[i][j]
        }
        if memo[i][j] != -1 {
            return memo[i][j]
        }
        var res int
        if i == m-1 {
            res = grid[i][j] + best(i, j+1)
        } else if j == n-1 {
            res = grid[i][j] + best(i+1, j)
        } else {
            res = grid[i][j] + min(best(i+1, j), best(i, j+1))
        }
        memo[i][j] = res
        return res
    }
    return best(0, 0)
}
*/

func minPathSum(grid [][]int) int {
    n := len(grid[0])
    dp := make([]int, n)
    for j := range dp {
        dp[j] = math.MaxInt32
    }
    dp[0] = 0
    for _, row := range grid {
        for j := 0; j < n; j++ {
            fromLeft := math.MaxInt32
            if j > 0 {
                fromLeft = dp[j-1]
            }
            dp[j] = row[j] + min(dp[j], fromLeft)
        }
    }
    return dp[n-1]
}
