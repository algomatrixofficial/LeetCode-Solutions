"""
Brute Force

class Solution:
    def isMatch(self, s: str, p: str) -> bool:
        def go(i, j):
            if j == len(p):
                return i == len(s)
            if p[j] == '*':
                return go(i, j + 1) or (i < len(s) and go(i + 1, j))
            return i < len(s) and p[j] in ('?', s[i]) and go(i + 1, j + 1)
        return go(0, 0)
"""

"""
Better Approach

class Solution:
    def isMatch(self, s: str, p: str) -> bool:
        m, n = len(s), len(p)
        dp = [[False] * (n + 1) for _ in range(m + 1)]
        dp[0][0] = True
        for j in range(1, n + 1):
            dp[0][j] = dp[0][j - 1] and p[j - 1] == '*'
        for i in range(1, m + 1):
            for j in range(1, n + 1):
                if p[j - 1] == '*':
                    dp[i][j] = dp[i][j - 1] or dp[i - 1][j]
                else:
                    dp[i][j] = dp[i - 1][j - 1] and p[j - 1] in ('?', s[i - 1])
        return dp[m][n]
"""

class Solution:
    def isMatch(self, s: str, p: str) -> bool:
        i = j = 0
        star, mark = -1, 0
        while i < len(s):
            if j < len(p) and p[j] in ('?', s[i]):
                i += 1
                j += 1
            elif j < len(p) and p[j] == '*':
                star = j
                j += 1
                mark = i
            elif star != -1:
                j = star + 1
                mark += 1
                i = mark
            else:
                return False
        while j < len(p) and p[j] == '*':
            j += 1
        return j == len(p)
