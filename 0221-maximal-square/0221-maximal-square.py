"""
Brute Force

class Solution:
    def maximalSquare(self, matrix: list[list[str]]) -> int:
        m, n = len(matrix), len(matrix[0])

        def all_ones(i, j, k):
            for t in range(k + 1):
                if matrix[i + k][j + t] != '1' or matrix[i + t][j + k] != '1':
                    return False
            return True

        best = 0
        for i in range(m):
            for j in range(n):
                k = 0
                while i + k < m and j + k < n and all_ones(i, j, k):
                    k += 1
                best = max(best, k)
        return best * best
"""

"""
Better Approach

class Solution:
    def maximalSquare(self, matrix: list[list[str]]) -> int:
        m, n = len(matrix), len(matrix[0])
        dp = [[0] * (n + 1) for _ in range(m + 1)]
        best = 0
        for i in range(1, m + 1):
            for j in range(1, n + 1):
                if matrix[i - 1][j - 1] == '1':
                    dp[i][j] = 1 + min(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1])
                    best = max(best, dp[i][j])
        return best * best
"""

class Solution:
    def maximalSquare(self, matrix: list[list[str]]) -> int:
        n = len(matrix[0])
        dp = [0] * (n + 1)
        best = 0
        for row in matrix:
            diag = 0
            for j in range(1, n + 1):
                up = dp[j]
                dp[j] = 1 + min(up, dp[j - 1], diag) if row[j - 1] == '1' else 0
                best = max(best, dp[j])
                diag = up
        return best * best
