"""
Brute Force

class Solution:
    def countDigitOne(self, n: int) -> int:
        return sum(str(i).count('1') for i in range(1, n + 1))
"""

"""
Better Approach

class Solution:
    def countDigitOne(self, n: int) -> int:
        def f(n):
            if n <= 0:
                return 0
            if n < 10:
                return 1
            p = 10 ** (len(str(n)) - 1)
            first, rest = divmod(n, p)
            lead = rest + 1 if first == 1 else p
            return lead + first * f(p - 1) + f(rest)
        return f(n)
"""

class Solution:
    def countDigitOne(self, n: int) -> int:
        count = 0
        m = 1
        while m <= n:
            a, b = divmod(n, m)
            count += (a + 8) // 10 * m + (b + 1 if a % 10 == 1 else 0)
            m *= 10
        return count
