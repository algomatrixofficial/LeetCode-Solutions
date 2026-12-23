"""
Brute Force

class Solution:
    def allPossibleFBT(self, n: int) -> list[TreeNode | None]:
        if n % 2 == 0:
            return []
        if n == 1:
            return [TreeNode(0)]
        res = []
        for left in range(1, n, 2):
            for l in self.allPossibleFBT(left):
                for r in self.allPossibleFBT(n - 1 - left):
                    res.append(TreeNode(0, l, r))
        return res
"""

"""
Better Approach

class Solution:
    def allPossibleFBT(self, n: int) -> list[TreeNode | None]:
        memo = {}

        def build(k):
            if k % 2 == 0:
                return []
            if k == 1:
                return [TreeNode(0)]
            if k in memo:
                return memo[k]
            res = []
            for left in range(1, k, 2):
                for l in build(left):
                    for r in build(k - 1 - left):
                        res.append(TreeNode(0, l, r))
            memo[k] = res
            return res

        return build(n)
"""

class Solution:
    def allPossibleFBT(self, n: int) -> list[TreeNode | None]:
        if n % 2 == 0:
            return []
        dp = [[] for _ in range(n + 1)]
        dp[1] = [TreeNode(0)]
        for size in range(3, n + 1, 2):
            for left in range(1, size, 2):
                for l in dp[left]:
                    for r in dp[size - 1 - left]:
                        dp[size].append(TreeNode(0, l, r))
        return dp[n]
