"""
Brute Force

class Solution:
    def extremumRatioSum(self, nums: list[int]) -> int:
        n = len(nums)
        total = 0
        for i in range(n):
            mx = mn = nums[i]
            for j in range(i, n):
                mx = max(mx, nums[j])
                mn = min(mn, nums[j])
                total += mn // mx
        return total
"""

class Solution:
    def extremumRatioSum(self, nums: list[int]) -> int:
        total = run = 0
        for i, x in enumerate(nums):
            run = run + 1 if i > 0 and x == nums[i - 1] else 1
            total += run
        return total
