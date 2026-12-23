"""
Brute Force

class Solution:
    def minPathSum(self, grid: list[list[int]]) -> int:
        m, n = len(grid), len(grid[0])

        def best(i, j):
            if i == m - 1 and j == n - 1:
                return grid[i][j]
            if i == m - 1:
                return grid[i][j] + best(i, j + 1)
            if j == n - 1:
                return grid[i][j] + best(i + 1, j)
            return grid[i][j] + min(best(i + 1, j), best(i, j + 1))

        return best(0, 0)
"""

"""
Better Approach

class Solution:
    def minPathSum(self, grid: list[list[int]]) -> int:
        m, n = len(grid), len(grid[0])
        memo = {}

        def best(i, j):
            if i == m - 1 and j == n - 1:
                return grid[i][j]
            if (i, j) in memo:
                return memo[(i, j)]
            if i == m - 1:
                res = grid[i][j] + best(i, j + 1)
            elif j == n - 1:
                res = grid[i][j] + best(i + 1, j)
            else:
                res = grid[i][j] + min(best(i + 1, j), best(i, j + 1))
            memo[(i, j)] = res
            return res

        return best(0, 0)
"""

class Solution:
    def minPathSum(self, grid: list[list[int]]) -> int:
        n = len(grid[0])
        dp = [float('inf')] * n
        dp[0] = 0
        for row in grid:
            for j in range(n):
                from_left = dp[j - 1] if j > 0 else float('inf')
                dp[j] = row[j] + min(dp[j], from_left)
        return dp[n - 1]
