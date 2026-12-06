"""
Brute Force

class Solution:
    def rearrangeArray(self, nums: List[int], k: int) -> List[int]:
        n = len(nums)
        used = [False] * n
        order = []

        def build(total):
            if len(order) == n:
                return True
            for i in range(n):
                if used[i] or total + nums[i] == k:
                    continue
                used[i] = True
                order.append(nums[i])
                if build(total + nums[i]):
                    return True
                order.pop()
                used[i] = False
            return False

        return order if build(0) else []
"""

"""
Better Approach

class Solution:
    def rearrangeArray(self, nums: List[int], k: int) -> List[int]:
        def valid(a):
            total = 0
            for x in a:
                total += x
                if total == k:
                    return False
            return True

        a = sorted(nums)
        if valid(a):
            return a
        n = len(a)
        for i in range(n):
            for j in range(i + 1, n):
                a[i], a[j] = a[j], a[i]
                if valid(a):
                    return a
                a[i], a[j] = a[j], a[i]
        for j in range(n):
            b = a[:j] + a[j + 1:] + [a[j]]
            if valid(b):
                return b
        return []
"""

class Solution:
    def rearrangeArray(self, nums: List[int], k: int) -> List[int]:
        a = sorted(nums)
        n = len(a)
        if sum(a) == k:
            return []
        total = 0
        for i in range(n):
            total += a[i]
            if total > k:
                break
            if total < k:
                continue
            for j in range(i + 1, n):
                if a[j] != a[i]:
                    a[i], a[j] = a[j], a[i]
                    return a
            for j in range(i):
                if a[j] != a[i]:
                    return a[:j] + a[j + 1:] + [a[j]]
            return []
        return a
