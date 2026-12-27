"""
Brute Force

class Solution:
    def lengthOfLongestSubstring(self, s: str) -> int:
        longest = 0
        for left in range(len(s)):
            seen = set()
            for right in range(left, len(s)):
                if s[right] in seen:
                    break
                seen.add(s[right])
                longest = max(longest, right - left + 1)
        return longest
"""

"""
Better Approach

class Solution:
    def lengthOfLongestSubstring(self, s: str) -> int:
        seen = set()
        left = longest = 0
        for right in range(len(s)):
            while s[right] in seen:
                seen.remove(s[left])
                left += 1
            seen.add(s[right])
            longest = max(longest, right - left + 1)
        return longest
"""

class Solution:
    def lengthOfLongestSubstring(self, s: str) -> int:
        last = {}
        left = longest = 0
        for right, c in enumerate(s):
            if last.get(c, -1) >= left:
                left = last[c] + 1
            last[c] = right
            longest = max(longest, right - left + 1)
        return longest
