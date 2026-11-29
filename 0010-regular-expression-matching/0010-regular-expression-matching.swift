/*
Brute Force

class Solution {
    func isMatch(_ s: String, _ p: String) -> Bool {
        let s = Array(s), p = Array(p)
        func match(_ i: Int, _ j: Int) -> Bool {
            if j == p.count { return i == s.count }
            let first = i < s.count && (p[j] == s[i] || p[j] == ".")
            if j + 1 < p.count && p[j + 1] == "*" { return match(i, j + 2) || (first && match(i + 1, j)) }
            return first && match(i + 1, j + 1)
        }
        return match(0, 0)
    }
}
*/

/*
Better Approach

class Solution {
    func isMatch(_ s: String, _ p: String) -> Bool {
        let s = Array(s), p = Array(p)
        var memo = [[Bool?]](repeating: [Bool?](repeating: nil, count: p.count + 1), count: s.count + 1)
        func match(_ i: Int, _ j: Int) -> Bool {
            if let v = memo[i][j] { return v }
            var ans: Bool
            if j == p.count {
                ans = i == s.count
            } else {
                let first = i < s.count && (p[j] == s[i] || p[j] == ".")
                if j + 1 < p.count && p[j + 1] == "*" { ans = match(i, j + 2) || (first && match(i + 1, j)) }
                else { ans = first && match(i + 1, j + 1) }
            }
            memo[i][j] = ans
            return ans
        }
        return match(0, 0)
    }
}
*/

class Solution {
    func isMatch(_ s: String, _ p: String) -> Bool {
        let s = Array(s), p = Array(p)
        let m = s.count, n = p.count
        var dp = [[Bool]](repeating: [Bool](repeating: false, count: n + 2), count: m + 1)
        dp[m][n] = true
        for i in stride(from: m, through: 0, by: -1) {
            for j in stride(from: n - 1, through: 0, by: -1) {
                let first = i < m && (p[j] == s[i] || p[j] == ".")
                if j + 1 < n && p[j + 1] == "*" {
                    dp[i][j] = dp[i][j + 2] || (first && dp[i + 1][j])
                } else {
                    dp[i][j] = first && dp[i + 1][j + 1]
                }
            }
        }
        return dp[0][0]
    }
}
