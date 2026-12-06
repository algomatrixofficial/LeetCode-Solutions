"""
Brute Force

class Solution:
    def simulateArray(self, nums: list[int], k: int) -> list[int]:
        a = nums[:]
        n = len(a)
        for _ in range(k):
            updated = a[:]
            for i in range(n):
                if i > 0 and a[i] > a[i - 1]:
                    updated[i] += 1
                if i < n - 1 and a[i] <= a[i + 1]:
                    updated[i] -= 1
            a = updated
        return a
"""

"""
Better Approach

class Solution:
    def simulateArray(self, nums: list[int], k: int) -> list[int]:
        n = len(nums)
        cur, nxt = nums[:], [0] * n
        for _ in range(k):
            for i in range(n):
                d = 0
                if i > 0 and cur[i] > cur[i - 1]:
                    d += 1
                if i < n - 1 and cur[i] <= cur[i + 1]:
                    d -= 1
                nxt[i] = cur[i] + d
            cur, nxt = nxt, cur
        return cur
"""

class Solution:
    def simulateArray(self, nums: list[int], k: int) -> list[int]:
        n = len(nums)
        for _ in range(k):
            prev = nums[0]
            for i in range(n):
                cur, d = nums[i], 0
                if i > 0 and cur > prev:
                    d += 1
                if i < n - 1 and cur <= nums[i + 1]:
                    d -= 1
                prev = cur
                nums[i] = cur + d
        return nums
