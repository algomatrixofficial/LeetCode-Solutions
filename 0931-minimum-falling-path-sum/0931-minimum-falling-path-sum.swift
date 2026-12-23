/*
Brute Force

class Solution {
    func minFallingPathSum(_ matrix: [[Int]]) -> Int {
        let n = matrix.count
        func fall(_ i: Int, _ j: Int) -> Int {
            if j < 0 || j >= n { return Int.max }
            if i == n - 1 { return matrix[i][j] }
            return matrix[i][j] + min(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1))
        }
        return (0..<n).map { fall(0, $0) }.min()!
    }
}
*/

/*
Better Approach

class Solution {
    func minFallingPathSum(_ matrix: [[Int]]) -> Int {
        let n = matrix.count
        var memo = [[Int?]](repeating: [Int?](repeating: nil, count: n), count: n)
        func fall(_ i: Int, _ j: Int) -> Int {
            if j < 0 || j >= n { return Int.max }
            if i == n - 1 { return matrix[i][j] }
            if let v = memo[i][j] { return v }
            let res = matrix[i][j] + min(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1))
            memo[i][j] = res
            return res
        }
        return (0..<n).map { fall(0, $0) }.min()!
    }
}
*/

class Solution {
    func minFallingPathSum(_ matrix: [[Int]]) -> Int {
        let n = matrix.count
        var dp = matrix[0]
        for i in 1..<n {
            var cur = [Int](repeating: 0, count: n)
            for j in 0..<n {
                var best = dp[j]
                if j > 0 { best = min(best, dp[j - 1]) }
                if j < n - 1 { best = min(best, dp[j + 1]) }
                cur[j] = matrix[i][j] + best
            }
            dp = cur
        }
        return dp.min()!
    }
}
