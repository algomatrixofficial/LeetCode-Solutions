"""
Brute Force

class Solution:
    def myPow(self, x: float, n: int) -> float:
        if n < 0:
            x, n = 1 / x, -n
        ans = 1.0
        for _ in range(n):
            ans *= x
        return ans
"""

"""
Better Approach

class Solution:
    def myPow(self, x: float, n: int) -> float:
        def power(e):
            if e == 0:
                return 1.0
            half = power(e // 2)
            return half * half * x if e % 2 else half * half
        if n < 0:
            x, n = 1 / x, -n
        return power(n)
"""

class Solution:
    def myPow(self, x: float, n: int) -> float:
        neg = n < 0
        e = -n if neg else n
        ans = 1.0
        while e:
            if e & 1:
                ans *= x
            x *= x
            e >>= 1
        return 1 / ans if neg else ans
