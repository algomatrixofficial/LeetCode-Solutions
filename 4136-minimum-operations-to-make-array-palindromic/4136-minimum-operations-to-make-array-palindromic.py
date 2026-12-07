"""
Brute Force

class Solution:
    def minOperations(self, nums: list[int]) -> int:
        a = nums[:]
        n, ops = len(a), 0
        while True:
            i = 0
            while i < n // 2 and a[i] == a[n - 1 - i]:
                i += 1
            if i == n // 2:
                return ops
            x, y = a[i], a[n - 1 - i]
            a = [y if v == x else v for v in a]
            ops += 1
"""

"""
Better Approach

class Solution:
    def minOperations(self, nums: list[int]) -> int:
        n = len(nums)
        adj = defaultdict(list)
        for i in range(n // 2):
            x, y = nums[i], nums[n - 1 - i]
            if x != y:
                adj[x].append(y)
                adj[y].append(x)
        seen = set()
        ops = 0
        for start in adj:
            if start in seen:
                continue
            seen.add(start)
            stack, size = [start], 0
            while stack:
                v = stack.pop()
                size += 1
                for w in adj[v]:
                    if w not in seen:
                        seen.add(w)
                        stack.append(w)
            ops += size - 1
        return ops
"""

class Solution:
    def minOperations(self, nums: list[int]) -> int:
        parent = {}

        def find(x):
            parent.setdefault(x, x)
            while parent[x] != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x

        n, ops = len(nums), 0
        for i in range(n // 2):
            a, b = find(nums[i]), find(nums[n - 1 - i])
            if a != b:
                parent[a] = b
                ops += 1
        return ops
