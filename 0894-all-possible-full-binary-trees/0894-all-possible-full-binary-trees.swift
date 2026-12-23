/*
Brute Force

class Solution {
    func allPossibleFBT(_ n: Int) -> [TreeNode?] {
        if n % 2 == 0 { return [] }
        if n == 1 { return [TreeNode(0)] }
        var res = [TreeNode?]()
        for left in stride(from: 1, to: n, by: 2) {
            for l in allPossibleFBT(left) {
                for r in allPossibleFBT(n - 1 - left) {
                    res.append(TreeNode(0, l, r))
                }
            }
        }
        return res
    }
}
*/

/*
Better Approach

class Solution {
    var memo = [Int: [TreeNode?]]()

    func allPossibleFBT(_ n: Int) -> [TreeNode?] {
        if n % 2 == 0 { return [] }
        if n == 1 { return [TreeNode(0)] }
        if let cached = memo[n] { return cached }
        var res = [TreeNode?]()
        for left in stride(from: 1, to: n, by: 2) {
            for l in allPossibleFBT(left) {
                for r in allPossibleFBT(n - 1 - left) {
                    res.append(TreeNode(0, l, r))
                }
            }
        }
        memo[n] = res
        return res
    }
}
*/

class Solution {
    func allPossibleFBT(_ n: Int) -> [TreeNode?] {
        if n % 2 == 0 { return [] }
        var dp = [[TreeNode?]](repeating: [], count: n + 1)
        dp[1] = [TreeNode(0)]
        for size in stride(from: 3, through: n, by: 2) {
            for left in stride(from: 1, to: size, by: 2) {
                for l in dp[left] {
                    for r in dp[size - 1 - left] {
                        dp[size].append(TreeNode(0, l, r))
                    }
                }
            }
        }
        return dp[n]
    }
}
