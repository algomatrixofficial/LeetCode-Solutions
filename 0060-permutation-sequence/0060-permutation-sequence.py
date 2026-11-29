"""
Brute Force

class Solution:
    def getPermutation(self, n: int, k: int) -> str:
        for i, p in enumerate(permutations(range(1, n + 1)), 1):
            if i == k:
                return ''.join(map(str, p))
"""

"""
Better Approach

class Solution:
    def getPermutation(self, n: int, k: int) -> str:
        count = 0
        used = [False] * (n + 1)
        cur = []
        def dfs():
            nonlocal count
            if len(cur) == n:
                count += 1
                return count == k
            for d in range(1, n + 1):
                if not used[d]:
                    used[d] = True
                    cur.append(str(d))
                    if dfs():
                        return True
                    cur.pop()
                    used[d] = False
            return False
        dfs()
        return ''.join(cur)
"""

class Solution:
    def getPermutation(self, n: int, k: int) -> str:
        fact = [1] * (n + 1)
        for i in range(1, n + 1):
            fact[i] = fact[i - 1] * i
        digits = [str(i) for i in range(1, n + 1)]
        k -= 1
        ans = []
        for i in range(n, 0, -1):
            idx, k = divmod(k, fact[i - 1])
            ans.append(digits.pop(idx))
        return ''.join(ans)
