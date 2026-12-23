"""
Brute Force

class Solution:
    def transpose(self, matrix: list[list[int]]) -> list[list[int]]:
        m, n = len(matrix), len(matrix[0])
        res = []
        for col in range(n):
            row = []
            for i in range(m):
                for j in range(n):
                    if j == col:
                        row.append(matrix[i][j])
            res.append(row)
        return res
"""

"""
Better Approach

class Solution:
    def transpose(self, matrix: list[list[int]]) -> list[list[int]]:
        m, n = len(matrix), len(matrix[0])
        res = [[0] * m for _ in range(n)]
        for i in range(m):
            for j in range(n):
                res[j][i] = matrix[i][j]
        return res
"""

class Solution:
    def transpose(self, matrix: list[list[int]]) -> list[list[int]]:
        return [list(col) for col in zip(*matrix)]
