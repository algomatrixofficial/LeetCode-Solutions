/*
Brute Force

class Solution {
    func maximalSquare(_ matrix: [[Character]]) -> Int {
        let m = matrix.count, n = matrix[0].count
        func allOnes(_ i: Int, _ j: Int, _ k: Int) -> Bool {
            for t in 0...k {
                if matrix[i + k][j + t] != "1" || matrix[i + t][j + k] != "1" { return false }
            }
            return true
        }
        var best = 0
        for i in 0..<m {
            for j in 0..<n {
                var k = 0
                while i + k < m && j + k < n && allOnes(i, j, k) { k += 1 }
                best = max(best, k)
            }
        }
        return best * best
    }
}
*/

/*
Better Approach

class Solution {
    func maximalSquare(_ matrix: [[Character]]) -> Int {
        let m = matrix.count, n = matrix[0].count
        var dp = [[Int]](repeating: [Int](repeating: 0, count: n + 1), count: m + 1)
        var best = 0
        for i in 1...m {
            for j in 1...n where matrix[i - 1][j - 1] == "1" {
                dp[i][j] = 1 + min(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1])
                best = max(best, dp[i][j])
            }
        }
        return best * best
    }
}
*/

class Solution {
    func maximalSquare(_ matrix: [[Character]]) -> Int {
        let n = matrix[0].count
        var dp = [Int](repeating: 0, count: n + 1)
        var best = 0
        for row in matrix {
            var diag = 0
            for j in 1...n {
                let up = dp[j]
                dp[j] = row[j - 1] == "1" ? 1 + min(up, dp[j - 1], diag) : 0
                best = max(best, dp[j])
                diag = up
            }
        }
        return best * best
    }
}
