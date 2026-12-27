"""
Brute Force

class Solution:
    def trap(self, height: List[int]) -> int:
        n, total = len(height), 0
        for i in range(n):
            leftMax = max(height[:i + 1])
            rightMax = max(height[i:])
            total += min(leftMax, rightMax) - height[i]
        return total
"""

"""
Better Approach

class Solution:
    def trap(self, height: List[int]) -> int:
        n = len(height)
        prefixMax = [0] * n
        prefixMax[0] = height[0]
        for i in range(1, n):
            prefixMax[i] = max(prefixMax[i - 1], height[i])
        suffixMax = [0] * n
        suffixMax[n - 1] = height[n - 1]
        for i in range(n - 2, -1, -1):
            suffixMax[i] = max(suffixMax[i + 1], height[i])
        return sum(min(prefixMax[i], suffixMax[i]) - height[i] for i in range(n))
"""

class Solution:
    def trap(self, height: List[int]) -> int:
        left, right = 0, len(height) - 1
        leftMax = rightMax = total = 0
        while left < right:
            if height[left] <= height[right]:
                if leftMax > height[left]:
                    total += leftMax - height[left]
                else:
                    leftMax = height[left]
                left += 1
            else:
                if rightMax > height[right]:
                    total += rightMax - height[right]
                else:
                    rightMax = height[right]
                right -= 1
        return total
