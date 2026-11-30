/*
Brute Force

class Solution {
    func diffWaysToCompute(_ expression: String) -> [Int] {
        let e = Array(expression)
        var res = [Int]()
        for i in 0..<e.count {
            let c = e[i]
            if c == "+" || c == "-" || c == "*" {
                for a in diffWaysToCompute(String(e[0..<i])) {
                    for b in diffWaysToCompute(String(e[(i + 1)...])) {
                        res.append(c == "+" ? a + b : c == "-" ? a - b : a * b)
                    }
                }
            }
        }
        if res.isEmpty { res.append(Int(expression)!) }
        return res
    }
}
*/

/*
Better Approach

class Solution {
    var memo = [String: [Int]]()

    func diffWaysToCompute(_ expression: String) -> [Int] {
        if let v = memo[expression] { return v }
        let e = Array(expression)
        var res = [Int]()
        for i in 0..<e.count {
            let c = e[i]
            if c == "+" || c == "-" || c == "*" {
                for a in diffWaysToCompute(String(e[0..<i])) {
                    for b in diffWaysToCompute(String(e[(i + 1)...])) {
                        res.append(c == "+" ? a + b : c == "-" ? a - b : a * b)
                    }
                }
            }
        }
        if res.isEmpty { res.append(Int(expression)!) }
        memo[expression] = res
        return res
    }
}
*/

class Solution {
    func diffWaysToCompute(_ expression: String) -> [Int] {
        var nums = [Int]()
        var ops = [Character]()
        var num = 0
        for c in expression {
            if let d = c.wholeNumberValue {
                num = num * 10 + d
            } else {
                nums.append(num)
                ops.append(c)
                num = 0
            }
        }
        nums.append(num)
        let n = nums.count
        var dp = [[[Int]]](repeating: [[Int]](repeating: [], count: n), count: n)
        for i in 0..<n { dp[i][i] = [nums[i]] }
        if n >= 2 {
            for len in 2...n {
                for i in 0...(n - len) {
                    let j = i + len - 1
                    for k in i..<j {
                        let op = ops[k]
                        for a in dp[i][k] {
                            for b in dp[k + 1][j] {
                                dp[i][j].append(op == "+" ? a + b : op == "-" ? a - b : a * b)
                            }
                        }
                    }
                }
            }
        }
        return dp[0][n - 1]
    }
}
