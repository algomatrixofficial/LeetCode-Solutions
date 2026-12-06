"""
Brute Force

class Solution:
    def candyDistribution(self, numAdults: int, numChildren: int) -> int:
        adults = deque([0] * numAdults)
        children = deque([0] * numChildren + [1])
        t = 0
        while True:
            for_kids, for_adults = 8, 4
            if len(children) < for_kids:
                for_adults += for_kids - len(children)
            if len(adults) < for_adults:
                for_kids += for_adults - len(adults)
            for _ in range(min(for_adults, len(adults))):
                adults.popleft()
            for _ in range(min(for_kids, len(children))):
                if children.popleft() == 1:
                    return t
            t += 5
"""

"""
Better Approach

class Solution:
    def candyDistribution(self, numAdults: int, numChildren: int) -> int:
        adults, kids, t = numAdults, numChildren + 1, 0
        while True:
            kids_get = min(kids, 8 + max(0, 4 - adults))
            adults_get = min(adults, 4 + max(0, 8 - kids))
            if kids_get >= kids:
                return t
            kids -= kids_get
            adults -= adults_get
            t += 5
"""

class Solution:
    def candyDistribution(self, numAdults: int, numChildren: int) -> int:
        kids = numChildren + 1
        bags = min((kids + 7) // 8, (kids + numAdults + 11) // 12)
        return 5 * (bags - 1)
