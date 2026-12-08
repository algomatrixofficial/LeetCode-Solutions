"""
Brute Force

class Solution(object):
    def trap(self, height):
        n, total = len(height), 0
        for i in range(n):
            left_max = max(height[:i + 1])
            right_max = max(height[i:])
            total += min(left_max, right_max) - height[i]
        return total
"""

"""
Better Approach

class Solution(object):
    def trap(self, height):
        n = len(height)
        prefix_max = [0] * n
        prefix_max[0] = height[0]
        for i in range(1, n):
            prefix_max[i] = max(prefix_max[i - 1], height[i])
        suffix_max = [0] * n
        suffix_max[n - 1] = height[n - 1]
        for i in range(n - 2, -1, -1):
            suffix_max[i] = max(suffix_max[i + 1], height[i])
        return sum(min(prefix_max[i], suffix_max[i]) - height[i] for i in range(n))
"""

class Solution(object):
    def trap(self, height):
        left, right = 0, len(height) - 1
        left_max = right_max = total = 0
        while left < right:
            if height[left] <= height[right]:
                if left_max > height[left]:
                    total += left_max - height[left]
                else:
                    left_max = height[left]
                left += 1
            else:
                if right_max > height[right]:
                    total += right_max - height[right]
                else:
                    right_max = height[right]
                right -= 1
        return total