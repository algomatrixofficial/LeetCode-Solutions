"""
Brute Force

class Solution:
    def cherryPickup(self, grid: list[list[int]]) -> int:
        m, n = len(grid), len(grid[0])

        def best(r, c1, c2):
            if not (0 <= c1 < n and 0 <= c2 < n):
                return float('-inf')
            here = grid[r][c1] if c1 == c2 else grid[r][c1] + grid[r][c2]
            if r == m - 1:
                return here
            return here + max(best(r + 1, c1 + d1, c2 + d2) for d1 in (-1, 0, 1) for d2 in (-1, 0, 1))

        return best(0, 0, n - 1)
"""

"""
Better Approach

class Solution:
    def cherryPickup(self, grid: list[list[int]]) -> int:
        m, n = len(grid), len(grid[0])
        memo = {}

        def best(r, c1, c2):
            if not (0 <= c1 < n and 0 <= c2 < n):
                return float('-inf')
            if (r, c1, c2) in memo:
                return memo[(r, c1, c2)]
            here = grid[r][c1] if c1 == c2 else grid[r][c1] + grid[r][c2]
            if r < m - 1:
                here += max(best(r + 1, c1 + d1, c2 + d2) for d1 in (-1, 0, 1) for d2 in (-1, 0, 1))
            memo[(r, c1, c2)] = here
            return here

        return best(0, 0, n - 1)
"""

class Solution:
    def cherryPickup(self, grid: list[list[int]]) -> int:
        m, n = len(grid), len(grid[0])
        NEG = float('-inf')
        dp = [[NEG] * n for _ in range(n)]
        dp[0][n - 1] = grid[0][0] + (grid[0][n - 1] if n > 1 else 0)
        for r in range(1, m):
            nxt = [[NEG] * n for _ in range(n)]
            for c1 in range(n):
                for c2 in range(n):
                    prev = NEG
                    for p1 in (c1 - 1, c1, c1 + 1):
                        for p2 in (c2 - 1, c2, c2 + 1):
                            if 0 <= p1 < n and 0 <= p2 < n and dp[p1][p2] > prev:
                                prev = dp[p1][p2]
                    if prev == NEG:
                        continue
                    nxt[c1][c2] = prev + (grid[r][c1] if c1 == c2 else grid[r][c1] + grid[r][c2])
            dp = nxt
        return max(max(row) for row in dp)
