"""
Brute Force

class Solution:
    def jump(self, nums: List[int]) -> int:
        n = len(nums)
        def go(i):
            if i >= n - 1:
                return 0
            best = float("inf")
            for s in range(1, nums[i] + 1):
                best = min(best, 1 + go(i + s))
            return best
        return go(0)
"""

"""
Better Approach

class Solution:
    def jump(self, nums: List[int]) -> int:
        n = len(nums)
        dp = [float("inf")] * n
        dp[n - 1] = 0
        for i in range(n - 2, -1, -1):
            for s in range(1, min(nums[i], n - 1 - i) + 1):
                dp[i] = min(dp[i], 1 + dp[i + s])
        return dp[0]
"""

class Solution:
    def jump(self, nums: List[int]) -> int:
        jumps = end = far = 0
        for i in range(len(nums) - 1):
            far = max(far, i + nums[i])
            if i == end:
                jumps += 1
                end = far
        return jumps
