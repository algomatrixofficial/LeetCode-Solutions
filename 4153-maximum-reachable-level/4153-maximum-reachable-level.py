"""
Brute Force

class Solution:
    def maxLevel(self, x: int, fastRate: int, slowRate: int, t: int) -> int:
        level = x
        while level < 100:
            cost = fastRate if level < 70 else slowRate
            if t < cost:
                break
            t -= cost
            level += 1
        return level
"""

class Solution:
    def maxLevel(self, x: int, fastRate: int, slowRate: int, t: int) -> int:
        level = x
        if level < 70:
            k = min(70 - level, t // fastRate)
            level += k
            t -= k * fastRate
        if level >= 70:
            level += min(100 - level, t // slowRate)
        return level
