"""
Brute Force

class Solution:
    def maxScore(self, events: list[list[int]], transitionCost: list[list[int]], decay: list[int]) -> int:
        n = len(events)

        def go(i, s, run):
            if i == n:
                return 0
            best = None
            for c in range(3):
                pen = decay[c] * run if c == s else transitionCost[s][c]
                v = events[i][c] - pen + go(i + 1, c, run + 1 if c == s else 1)
                if best is None or v > best:
                    best = v
            return best

        return max(events[0][s] + go(1, s, 1) for s in range(3))
"""

class Solution:
    def maxScore(self, events: list[list[int]], transitionCost: list[list[int]], decay: list[int]) -> int:
        n = len(events)
        best = [[0] * (n + 2) for _ in range(3)]
        for s in range(3):
            best[s][1] = events[0][s]
        for i in range(1, n):
            mx = [max(best[p][1:i + 1]) for p in range(3)]
            for s in range(3):
                row = best[s]
                d = decay[s]
                e = events[i][s]
                for k in range(i, 0, -1):
                    row[k + 1] = row[k] - d * k + e
                row[1] = max(mx[p] - transitionCost[p][s] for p in range(3) if p != s) + e
        return max(max(best[s][1:n + 1]) for s in range(3))
