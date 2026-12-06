"""
Brute Force

class Solution:
    def longestMirrorSubsequence(self, nums: List[int]) -> int:
        n = len(nums)
        best = 0
        for mask in range(1, 1 << n):
            seq = [nums[i] for i in range(n) if mask >> i & 1]
            half = len(seq) // 2
            if sum(seq[:half]) == sum(seq[len(seq) - half:]):
                best = max(best, len(seq))
        return best
"""

"""
Better Approach

class Solution:
    def longestMirrorSubsequence(self, nums: List[int]) -> int:
        OFF = 500

        def reach(arr):
            dp = [[False] * 1001 for _ in range(26)]
            dp[0][OFF] = True
            for x in arr:
                for k in range(25, 0, -1):
                    for s in range(1001):
                        if dp[k - 1][s] and 0 <= s + x <= 1000:
                            dp[k][s + x] = True
            return dp

        n = len(nums)
        best = 1
        for b in range(n + 1):
            left, right = reach(nums[:b]), reach(nums[b:])
            for k in range(1, 26):
                if any(left[k][s] and right[k][s] for s in range(1001)):
                    best = max(best, 2 * k)
        for p in range(n):
            left, right = reach(nums[:p]), reach(nums[p + 1:])
            for k in range(1, 26):
                if any(left[k][s] and right[k][s] for s in range(1001)):
                    best = max(best, 2 * k + 1)
        return best
"""

class Solution:
    def longestMirrorSubsequence(self, nums: List[int]) -> int:
        OFF, K = 500, 26
        n = len(nums)
        pre = [[0] * K for _ in range(n + 1)]
        suf = [[0] * K for _ in range(n + 2)]
        pre[0][0] = suf[n][0] = 1 << OFF
        for i, x in enumerate(nums):
            for k in range(K):
                pre[i + 1][k] = pre[i][k]
                if k:
                    prev = pre[i][k - 1]
                    pre[i + 1][k] |= prev << x if x >= 0 else prev >> -x
        for i in range(n - 1, -1, -1):
            x = nums[i]
            for k in range(K):
                suf[i][k] = suf[i + 1][k]
                if k:
                    prev = suf[i + 1][k - 1]
                    suf[i][k] |= prev << x if x >= 0 else prev >> -x
        best = 1
        for b in range(n + 1):
            for k in range(1, K):
                if pre[b][k] & suf[b][k]:
                    best = max(best, 2 * k)
        for p in range(n):
            for k in range(1, K):
                if pre[p][k] & suf[p + 1][k]:
                    best = max(best, 2 * k + 1)
        return best
