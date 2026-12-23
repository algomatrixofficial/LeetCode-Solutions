"""
Brute Force

class Solution:
    def findKthBit(self, n: int, k: int) -> str:
        s = "0"
        for _ in range(2, n + 1):
            inv = "".join('1' if c == '0' else '0' for c in reversed(s))
            s = s + "1" + inv
        return s[k - 1]
"""

"""
Better Approach

class Solution:
    def findKthBit(self, n: int, k: int) -> str:
        if n == 1:
            return '0'
        mid = 1 << (n - 1)
        if k == mid:
            return '1'
        if k < mid:
            return self.findKthBit(n - 1, k)
        return '1' if self.findKthBit(n - 1, 2 * mid - k) == '0' else '0'
"""

class Solution:
    def findKthBit(self, n: int, k: int) -> str:
        if k & 1:
            return str((k >> 1) & 1)
        odd = k // (k & -k)
        return str(1 - ((odd >> 1) & 1))
