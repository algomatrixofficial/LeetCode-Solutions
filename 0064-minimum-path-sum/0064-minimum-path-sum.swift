/*
Brute Force

class Solution {
    func minPathSum(_ grid: [[Int]]) -> Int {
        let m = grid.count, n = grid[0].count
        func best(_ i: Int, _ j: Int) -> Int {
            if i == m - 1 && j == n - 1 { return grid[i][j] }
            if i == m - 1 { return grid[i][j] + best(i, j + 1) }
            if j == n - 1 { return grid[i][j] + best(i + 1, j) }
            return grid[i][j] + min(best(i + 1, j), best(i, j + 1))
        }
        return best(0, 0)
    }
}
*/

/*
Better Approach

class Solution {
    func minPathSum(_ grid: [[Int]]) -> Int {
        let m = grid.count, n = grid[0].count
        var memo = [[Int]](repeating: [Int](repeating: -1, count: n), count: m)
        func best(_ i: Int, _ j: Int) -> Int {
            if i == m - 1 && j == n - 1 { return grid[i][j] }
            if memo[i][j] != -1 { return memo[i][j] }
            var res: Int
            if i == m - 1 { res = grid[i][j] + best(i, j + 1) }
            else if j == n - 1 { res = grid[i][j] + best(i + 1, j) }
            else { res = grid[i][j] + min(best(i + 1, j), best(i, j + 1)) }
            memo[i][j] = res
            return res
        }
        return best(0, 0)
    }
}
*/

class Solution {
    func minPathSum(_ grid: [[Int]]) -> Int {
        let n = grid[0].count
        var dp = [Int](repeating: Int.max, count: n)
        dp[0] = 0
        for row in grid {
            for j in 0..<n {
                let fromLeft = j > 0 ? dp[j - 1] : Int.max
                dp[j] = row[j] + min(dp[j], fromLeft)
            }
        }
        return dp[n - 1]
    }
}
