"""
Brute Force

class Solution:
    def largestRectangleArea(self, heights: List[int]) -> int:
        n, best = len(heights), 0
        for i in range(n):
            h = float("inf")
            for j in range(i, n):
                h = min(h, heights[j])
                best = max(best, h * (j - i + 1))
        return best
"""

"""
Better Approach

class Solution:
    def largestRectangleArea(self, heights: List[int]) -> int:
        n = len(heights)
        left, right = [-1] * n, [n] * n
        st = []
        for i in range(n):
            while st and heights[st[-1]] >= heights[i]:
                st.pop()
            left[i] = st[-1] if st else -1
            st.append(i)
        st = []
        for i in range(n - 1, -1, -1):
            while st and heights[st[-1]] >= heights[i]:
                st.pop()
            right[i] = st[-1] if st else n
            st.append(i)
        return max(heights[i] * (right[i] - left[i] - 1) for i in range(n))
"""

class Solution:
    def largestRectangleArea(self, heights: List[int]) -> int:
        st, best = [], 0
        n = len(heights)
        for i in range(n + 1):
            cur = 0 if i == n else heights[i]
            while st and heights[st[-1]] >= cur:
                h = heights[st.pop()]
                left = st[-1] if st else -1
                best = max(best, h * (i - left - 1))
            st.append(i)
        return best
