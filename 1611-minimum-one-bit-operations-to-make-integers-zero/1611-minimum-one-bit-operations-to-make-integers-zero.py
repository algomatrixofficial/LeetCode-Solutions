"""
Brute Force

class Solution:
    def minimumOneBitOperations(self, n: int) -> int:
        if n == 0:
            return 0
        limit = 1
        while limit <= n:
            limit <<= 1
        dist = {0: 0}
        q = deque([0])
        while q:
            x = q.popleft()
            if x == n:
                return dist[x]
            nxt = [x ^ 1]
            low = x & -x
            if low and (low << 1) < limit:
                nxt.append(x ^ (low << 1))
            for y in nxt:
                if y not in dist:
                    dist[y] = dist[x] + 1
                    q.append(y)
        return dist[n]
"""

"""
Better Approach

class Solution:
    def minimumOneBitOperations(self, n: int) -> int:
        if n == 0:
            return 0
        b = n.bit_length() - 1
        return ((1 << (b + 1)) - 1) - self.minimumOneBitOperations(n ^ (1 << b))
"""

class Solution:
    def minimumOneBitOperations(self, n: int) -> int:
        ans = 0
        while n:
            ans ^= n
            n >>= 1
        return ans
