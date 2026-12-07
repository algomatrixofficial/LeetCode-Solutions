"""
Brute Force

class Solution:
    def minStepsToTarget(self, grid: list[list[int]], target: list[int]) -> int:
        m, n = len(grid), len(grid[0])
        moves = [(-1, 0), (0, 1), (1, 0), (0, -1)]

        def bfs(sr, sc):
            dist = [[-1] * n for _ in range(m)]
            dist[sr][sc] = 1
            q = deque([(sr, sc)])
            while q:
                r, c = q.popleft()
                if [r, c] == target:
                    return dist[r][c]
                for d, (dr, dc) in enumerate(moves):
                    nr, nc = r + dr, c + dc
                    if grid[r][c] >> d & 1 and 0 <= nr < m and 0 <= nc < n and dist[nr][nc] == -1:
                        dist[nr][nc] = dist[r][c] + 1
                        q.append((nr, nc))
            return -1

        best = -1
        for r in range(m):
            for c in range(n):
                g = grid[r][c]
                if (r == 0 and g & 1) or (c == n - 1 and g & 2) or (r == m - 1 and g & 4) or (c == 0 and g & 8):
                    d = bfs(r, c)
                    if d != -1 and (best == -1 or d < best):
                        best = d
        return best
"""

"""
Better Approach

class Solution:
    def minStepsToTarget(self, grid: list[list[int]], target: list[int]) -> int:
        m, n = len(grid), len(grid[0])
        moves = [(-1, 0), (0, 1), (1, 0), (0, -1)]
        dist = [[-1] * n for _ in range(m)]
        tr, tc = target
        dist[tr][tc] = 0
        q = deque([(tr, tc)])
        while q:
            r, c = q.popleft()
            for d, (dr, dc) in enumerate(moves):
                nr, nc = r + dr, c + dc
                if grid[r][c] >> d & 1 and 0 <= nr < m and 0 <= nc < n and dist[nr][nc] == -1:
                    dist[nr][nc] = dist[r][c] + 1
                    q.append((nr, nc))
        best = -1
        for r in range(m):
            for c in range(n):
                g, d = grid[r][c], dist[r][c]
                entrance = (r == 0 and g & 1) or (c == n - 1 and g & 2) or (r == m - 1 and g & 4) or (c == 0 and g & 8)
                if entrance and d != -1 and (best == -1 or d + 1 < best):
                    best = d + 1
        return best
"""

class Solution:
    def minStepsToTarget(self, grid: list[list[int]], target: list[int]) -> int:
        m, n = len(grid), len(grid[0])
        moves = [(-1, 0), (0, 1), (1, 0), (0, -1)]
        dist = [[-1] * n for _ in range(m)]
        q = deque()
        for r in range(m):
            for c in range(n):
                g = grid[r][c]
                if (r == 0 and g & 1) or (c == n - 1 and g & 2) or (r == m - 1 and g & 4) or (c == 0 and g & 8):
                    dist[r][c] = 1
                    q.append((r, c))
        tr, tc = target
        while q:
            r, c = q.popleft()
            if r == tr and c == tc:
                return dist[r][c]
            g = grid[r][c]
            for d in range(4):
                if g >> d & 1:
                    nr, nc = r + moves[d][0], c + moves[d][1]
                    if 0 <= nr < m and 0 <= nc < n and dist[nr][nc] == -1:
                        dist[nr][nc] = dist[r][c] + 1
                        q.append((nr, nc))
        return -1
