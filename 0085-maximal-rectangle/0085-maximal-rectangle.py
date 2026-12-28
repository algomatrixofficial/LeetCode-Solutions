"""
Brute Force

class Solution:
    def maximalRectangle(self, matrix: List[List[str]]) -> int:
        m, n, best = len(matrix), len(matrix[0]), 0
        for r1 in range(m):
            for c1 in range(n):
                for r2 in range(r1, m):
                    for c2 in range(c1, n):
                        if all(matrix[r][c] == "1" for r in range(r1, r2 + 1) for c in range(c1, c2 + 1)):
                            best = max(best, (r2 - r1 + 1) * (c2 - c1 + 1))
        return best
"""

"""
Better Approach

class Solution:
    def maximalRectangle(self, matrix: List[List[str]]) -> int:
        m, n, best = len(matrix), len(matrix[0]), 0
        width = [[0] * n for _ in range(m)]
        for r in range(m):
            for c in range(n):
                if matrix[r][c] == "1":
                    width[r][c] = (width[r][c - 1] if c else 0) + 1
        for r in range(m):
            for c in range(n):
                w = float("inf")
                k = r
                while k >= 0 and width[k][c] > 0:
                    w = min(w, width[k][c])
                    best = max(best, w * (r - k + 1))
                    k -= 1
        return best
"""

class Solution:
    def maximalRectangle(self, matrix: List[List[str]]) -> int:
        n, best = len(matrix[0]), 0
        h = [0] * (n + 1)
        for row in matrix:
            for c in range(n):
                h[c] = h[c] + 1 if row[c] == "1" else 0
            st = []
            for i in range(n + 1):
                while st and h[st[-1]] >= h[i]:
                    height = h[st.pop()]
                    left = st[-1] if st else -1
                    best = max(best, height * (i - left - 1))
                st.append(i)
        return best
