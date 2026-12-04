"""
Brute Force

class Solution:
    def lastRemaining(self, n: int) -> int:
        v = list(range(1, n + 1))
        left = True
        while len(v) > 1:
            v = v[1::2] if left else v[::-1][1::2][::-1]
            left = not left
        return v[0]
"""

"""
Better Approach

class Solution:
    def lastRemaining(self, n: int) -> int:
        if n == 1:
            return 1
        return 2 * (n // 2 + 1 - self.lastRemaining(n // 2))
"""

class Solution:
    def lastRemaining(self, n: int) -> int:
        head, step, remaining, left = 1, 1, n, True
        while remaining > 1:
            if left or remaining % 2 == 1:
                head += step
            remaining //= 2
            step *= 2
            left = not left
        return head
