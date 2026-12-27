"""
Brute Force

class Solution:
    def findPermutationDifference(self, s: str, t: str) -> int:
        n = len(s)
        used = [False] * n
        total = 0
        for i in range(n):
            for j in range(n):
                if not used[j] and t[j] == s[i]:
                    used[j] = True
                    total += abs(i - j)
                    break
        return total
"""

class Solution:
    def findPermutationDifference(self, s: str, t: str) -> int:
        pos = {}
        for j, c in enumerate(t):
            pos.setdefault(c, []).append(j)
        ptr = dict.fromkeys(pos, 0)
        total = 0
        for i, c in enumerate(s):
            total += abs(i - pos[c][ptr[c]])
            ptr[c] += 1
        return total
