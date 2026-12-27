"""
Brute Force

class Solution:
    def countSubarrays(self, nums: List[int]) -> int:
        n = len(nums)
        count = 0
        for i in range(n):
            a = g = nums[i]
            for j in range(i, n):
                a &= nums[j]
                g = gcd(g, nums[j])
                if a == g:
                    count += 1
        return count
"""

class Solution:
    def countSubarrays(self, nums: List[int]) -> int:
        groups = []
        count = 0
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
                    count += hi - lo + 1
        return count
