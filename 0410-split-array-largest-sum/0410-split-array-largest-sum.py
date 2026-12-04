"""
Brute Force

class Solution:
    def splitArray(self, nums: List[int], k: int) -> int:
        n = len(nums)
        def solve(i, k):
            if k == 1:
                return sum(nums[i:])
            best, s = float('inf'), 0
            for j in range(i, n - k + 1):
                s += nums[j]
                best = min(best, max(s, solve(j + 1, k - 1)))
            return best
        return solve(0, k)
"""

"""
Better Approach

class Solution:
    def splitArray(self, nums: List[int], k: int) -> int:
        n = len(nums)
        pre = [0] * (n + 1)
        for i, x in enumerate(nums):
            pre[i + 1] = pre[i] + x
        INF = float('inf')
        dp = [[INF] * (n + 1) for _ in range(k + 1)]
        dp[0][0] = 0
        for p in range(1, k + 1):
            for i in range(1, n + 1):
                for j in range(p - 1, i):
                    if dp[p - 1][j] < INF:
                        dp[p][i] = min(dp[p][i], max(dp[p - 1][j], pre[i] - pre[j]))
        return dp[k][n]
"""

class Solution:
    def splitArray(self, nums: List[int], k: int) -> int:
        def can_split(limit):
            parts, s = 1, 0
            for x in nums:
                if s + x > limit:
                    parts += 1
                    s = 0
                s += x
            return parts <= k
        lo, hi = max(nums), sum(nums)
        while lo < hi:
            mid = (lo + hi) // 2
            if can_split(mid):
                hi = mid
            else:
                lo = mid + 1
        return lo
