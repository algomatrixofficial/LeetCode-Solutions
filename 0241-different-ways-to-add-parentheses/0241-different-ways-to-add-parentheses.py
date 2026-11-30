"""
Brute Force

class Solution:
    def diffWaysToCompute(self, expression: str) -> List[int]:
        res = []
        for i, c in enumerate(expression):
            if c in '+-*':
                for a in self.diffWaysToCompute(expression[:i]):
                    for b in self.diffWaysToCompute(expression[i + 1:]):
                        res.append(a + b if c == '+' else a - b if c == '-' else a * b)
        return res or [int(expression)]
"""

"""
Better Approach

class Solution:
    def diffWaysToCompute(self, expression: str) -> List[int]:
        @cache
        def solve(e):
            res = []
            for i, c in enumerate(e):
                if c in '+-*':
                    for a in solve(e[:i]):
                        for b in solve(e[i + 1:]):
                            res.append(a + b if c == '+' else a - b if c == '-' else a * b)
            return res or [int(e)]
        return solve(expression)
"""

class Solution:
    def diffWaysToCompute(self, expression: str) -> List[int]:
        nums, ops = [], []
        num = 0
        for c in expression:
            if c.isdigit():
                num = num * 10 + int(c)
            else:
                nums.append(num)
                ops.append(c)
                num = 0
        nums.append(num)
        n = len(nums)
        dp = [[[] for _ in range(n)] for _ in range(n)]
        for i in range(n):
            dp[i][i] = [nums[i]]
        for length in range(2, n + 1):
            for i in range(n - length + 1):
                j = i + length - 1
                for k in range(i, j):
                    op = ops[k]
                    for a in dp[i][k]:
                        for b in dp[k + 1][j]:
                            dp[i][j].append(a + b if op == '+' else a - b if op == '-' else a * b)
        return dp[0][n - 1]
