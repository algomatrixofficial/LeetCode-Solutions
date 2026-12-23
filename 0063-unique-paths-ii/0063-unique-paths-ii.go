/*
Brute Force

func uniquePathsWithObstacles(obstacleGrid [][]int) int {
    m, n := len(obstacleGrid), len(obstacleGrid[0])
    var paths func(i, j int) int
    paths = func(i, j int) int {
        if i >= m || j >= n || obstacleGrid[i][j] == 1 {
            return 0
        }
        if i == m-1 && j == n-1 {
            return 1
        }
        return paths(i+1, j) + paths(i, j+1)
    }
    return paths(0, 0)
}
*/

/*
Better Approach

func uniquePathsWithObstacles(obstacleGrid [][]int) int {
    m, n := len(obstacleGrid), len(obstacleGrid[0])
    memo := make([][]int, m)
    for i := range memo {
        memo[i] = make([]int, n)
        for j := range memo[i] {
            memo[i][j] = -1
        }
    }
    var paths func(i, j int) int
    paths = func(i, j int) int {
        if i >= m || j >= n || obstacleGrid[i][j] == 1 {
            return 0
        }
        if i == m-1 && j == n-1 {
            return 1
        }
        if memo[i][j] == -1 {
            memo[i][j] = paths(i+1, j) + paths(i, j+1)
        }
        return memo[i][j]
    }
    return paths(0, 0)
}
*/

func uniquePathsWithObstacles(obstacleGrid [][]int) int {
    n := len(obstacleGrid[0])
    dp := make([]int, n)
    dp[0] = 1
    for _, row := range obstacleGrid {
        for j := 0; j < n; j++ {
            if row[j] == 1 {
                dp[j] = 0
            } else if j > 0 {
                dp[j] += dp[j-1]
            }
        }
    }
    return dp[n-1]
}
