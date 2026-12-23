/*
Brute Force

class Solution {
    func uniquePathsWithObstacles(_ obstacleGrid: [[Int]]) -> Int {
        let m = obstacleGrid.count, n = obstacleGrid[0].count
        func paths(_ i: Int, _ j: Int) -> Int {
            if i >= m || j >= n || obstacleGrid[i][j] == 1 { return 0 }
            if i == m - 1 && j == n - 1 { return 1 }
            return paths(i + 1, j) + paths(i, j + 1)
        }
        return paths(0, 0)
    }
}
*/

/*
Better Approach

class Solution {
    func uniquePathsWithObstacles(_ obstacleGrid: [[Int]]) -> Int {
        let m = obstacleGrid.count, n = obstacleGrid[0].count
        var memo = [[Int]](repeating: [Int](repeating: -1, count: n), count: m)
        func paths(_ i: Int, _ j: Int) -> Int {
            if i >= m || j >= n || obstacleGrid[i][j] == 1 { return 0 }
            if i == m - 1 && j == n - 1 { return 1 }
            if memo[i][j] == -1 { memo[i][j] = paths(i + 1, j) + paths(i, j + 1) }
            return memo[i][j]
        }
        return paths(0, 0)
    }
}
*/

class Solution {
    func uniquePathsWithObstacles(_ obstacleGrid: [[Int]]) -> Int {
        let n = obstacleGrid[0].count
        var dp = [Int](repeating: 0, count: n)
        dp[0] = 1
        for row in obstacleGrid {
            for j in 0..<n {
                if row[j] == 1 { dp[j] = 0 }
                else if j > 0 { dp[j] += dp[j - 1] }
            }
        }
        return dp[n - 1]
    }
}
