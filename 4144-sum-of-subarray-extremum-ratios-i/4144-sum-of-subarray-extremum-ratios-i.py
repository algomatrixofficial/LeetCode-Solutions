"""
Brute Force

class Solution:
    def extremumRatioSum(self, nums: list[int]) -> float:
        n = len(nums)
        total = 0.0
        for i in range(n):
            for j in range(i, n):
                sub = nums[i:j + 1]
                total += max(sub) / min(sub)
        return total
"""

class Solution:
    def extremumRatioSum(self, nums: list[int]) -> float:
        n = len(nums)
        total = 0.0
        for i in range(n):
            mx = mn = nums[i]
            for j in range(i, n):
                if nums[j] > mx:
                    mx = nums[j]
                if nums[j] < mn:
                    mn = nums[j]
                total += mx / mn
        return total
