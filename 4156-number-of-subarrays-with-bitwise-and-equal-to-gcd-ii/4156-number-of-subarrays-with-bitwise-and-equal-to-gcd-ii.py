"""
Brute Force

class Solution:
    def countSubarrays(self, nums: List[int], queries: List[List[int]]) -> List[int]:
        ans = []
        for l, r in queries:
            count = 0
            for i in range(l, r + 1):
                a = g = nums[i]
                for j in range(i, r + 1):
                    a &= nums[j]
                    g = gcd(g, nums[j])
                    if a == g:
                        count += 1
            ans.append(count)
        return ans
"""

class Solution:
    def countSubarrays(self, nums: List[int], queries: List[List[int]]) -> List[int]:
        n = len(nums)
        b1 = [0] * (n + 2)
        b2 = [0] * (n + 2)

        def add(b, i, v):
            i += 1
            while i <= n + 1:
                b[i] += v
                i += i & -i

        def prefix_sum(i):
            if i < 0:
                return 0
            j = i + 1
            s1 = s2 = 0
            while j > 0:
                s1 += b1[j]
                s2 += b2[j]
                j -= j & -j
            return s1 * (i + 1) - s2

        by_right = [[] for _ in range(n)]
        for k, (l, r) in enumerate(queries):
            by_right[r].append(k)
        ans = [0] * len(queries)
        groups = []
        for j, x in enumerate(nums):
            nxt = []
            for a, g, lo, hi in groups:
                a &= x
                g = gcd(g, x)
                if nxt and nxt[-1][0] == a and nxt[-1][1] == g:
                    nxt[-1][3] = hi
                else:
                    nxt.append([a, g, lo, hi])
            if nxt and nxt[-1][0] == x and nxt[-1][1] == x:
                nxt[-1][3] = j
            else:
                nxt.append([x, x, j, j])
            groups = nxt
            for a, g, lo, hi in groups:
                if a == g:
                    add(b1, lo, 1)
                    add(b1, hi + 1, -1)
                    add(b2, lo, lo)
                    add(b2, hi + 1, -(hi + 1))
            if by_right[j]:
                right = prefix_sum(j)
                for k in by_right[j]:
                    ans[k] = right - prefix_sum(queries[k][0] - 1)
        return ans
