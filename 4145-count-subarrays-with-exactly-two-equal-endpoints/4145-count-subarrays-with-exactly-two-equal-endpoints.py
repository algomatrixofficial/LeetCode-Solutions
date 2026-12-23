"""
Brute Force

class Solution:
    def countSubarrays(self, nums: list[int]) -> int:
        n = len(nums)
        count = 0
        for i in range(n):
            for j in range(i + 1, n):
                if nums[j] == nums[i]:
                    count += 1
                    break
        return count
"""

class Solution:
    def countSubarrays(self, nums: list[int]) -> int:
        seen = set()
        count = 0
        for x in nums:
            if x in seen:
                count += 1
            else:
                seen.add(x)
        return count
