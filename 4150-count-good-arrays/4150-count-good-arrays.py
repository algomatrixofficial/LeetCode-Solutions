"""
Brute Force

class Solution:
    def countGoodArrays(self, nums: list[int]) -> int:
        MOD = 10**9 + 7
        n = len(nums)

        def go(i, prev):
            if i == n:
                return 1
            total = 0
            for v in range(1, nums[i] + 1):
                if i == 0 or abs(v - prev) <= 1:
                    total += go(i + 1, v)
            return total % MOD

        return go(0, 0)
"""

class Solution:
    def countGoodArrays(self, nums: list[int]) -> int:
        MOD = 10**9 + 7
        dp = [0] * 102
        for v in range(1, nums[0] + 1):
            dp[v] = 1
        for x in nums[1:]:
            nd = [0] * 102
            for v in range(1, x + 1):
                nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD
            dp = nd
        return sum(dp) % MOD
