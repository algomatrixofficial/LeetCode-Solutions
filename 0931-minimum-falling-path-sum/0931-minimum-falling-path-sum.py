"""
Brute Force

class Solution:
    def minFallingPathSum(self, matrix: list[list[int]]) -> int:
        n = len(matrix)

        def fall(i, j):
            if j < 0 or j >= n:
                return float('inf')
            if i == n - 1:
                return matrix[i][j]
            return matrix[i][j] + min(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1))

        return min(fall(0, j) for j in range(n))
"""

"""
Better Approach

class Solution:
    def minFallingPathSum(self, matrix: list[list[int]]) -> int:
        n = len(matrix)
        memo = {}

        def fall(i, j):
            if j < 0 or j >= n:
                return float('inf')
            if i == n - 1:
                return matrix[i][j]
            if (i, j) not in memo:
                memo[(i, j)] = matrix[i][j] + min(fall(i + 1, j - 1), fall(i + 1, j), fall(i + 1, j + 1))
            return memo[(i, j)]

        return min(fall(0, j) for j in range(n))
"""

class Solution:
    def minFallingPathSum(self, matrix: list[list[int]]) -> int:
        n = len(matrix)
        dp = matrix[0][:]
        for i in range(1, n):
            cur = [0] * n
            for j in range(n):
                best = dp[j]
                if j > 0:
                    best = min(best, dp[j - 1])
                if j < n - 1:
                    best = min(best, dp[j + 1])
                cur[j] = matrix[i][j] + best
            dp = cur
        return min(dp)
