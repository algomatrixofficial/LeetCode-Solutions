"""
Brute Force

class Solution:
    def sortArray(self, nums: list[int], pre: list[int], cost: list[int]) -> int:
        start, goal = tuple(nums), tuple(sorted(nums))
        states, frontier = {start}, [start]
        while frontier:
            nxt = []
            for s in frontier:
                for p in pre:
                    t = s[:p][::-1] + s[p:]
                    if t not in states:
                        states.add(t)
                        nxt.append(t)
            frontier = nxt
        if goal not in states:
            return -1
        dist = {s: float('inf') for s in states}
        dist[start] = 0
        changed = True
        while changed:
            changed = False
            for s in states:
                if dist[s] == float('inf'):
                    continue
                for p, c in zip(pre, cost):
                    t = s[:p][::-1] + s[p:]
                    if dist[s] + c < dist[t]:
                        dist[t] = dist[s] + c
                        changed = True
        return dist[goal]
"""

"""
Better Approach

class Solution:
    def sortArray(self, nums: list[int], pre: list[int], cost: list[int]) -> int:
        start, goal = tuple(nums), tuple(sorted(nums))
        dist = {start: 0}
        pq = [(0, start)]
        while pq:
            d, s = heapq.heappop(pq)
            if s == goal:
                return d
            if d > dist[s]:
                continue
            for p, c in zip(pre, cost):
                t = s[:p][::-1] + s[p:]
                if d + c < dist.get(t, float('inf')):
                    dist[t] = d + c
                    heapq.heappush(pq, (d + c, t))
        return -1
"""

class Solution:
    def sortArray(self, nums: list[int], pre: list[int], cost: list[int]) -> int:
        n = len(nums)
        start = sum(v << (3 * i) for i, v in enumerate(nums))
        goal = sum(i << (3 * i) for i in range(n))

        def flip(s, p):
            low = s & ((1 << (3 * p)) - 1)
            res = s ^ low
            for i in range(p):
                res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i))
            return res

        dist = {start: 0}
        pq = [(0, start)]
        while pq:
            d, s = heapq.heappop(pq)
            if s == goal:
                return d
            if d > dist[s]:
                continue
            for p, c in zip(pre, cost):
                t = flip(s, p)
                if d + c < dist.get(t, 1 << 62):
                    dist[t] = d + c
                    heapq.heappush(pq, (d + c, t))
        return -1
