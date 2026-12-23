"""
Brute Force

class Solution:
    def calculateScore(self, word: str, chars: str, limits: list[int]) -> int:
        score = 0
        for ch, lim in zip(chars, limits):
            used = 0
            for c in word:
                if c == ch and used < lim:
                    used += 1
                    score += 1
        return score
"""

class Solution:
    def calculateScore(self, word: str, chars: str, limits: list[int]) -> int:
        cnt = Counter(word)
        return sum(min(cnt[ch], lim) for ch, lim in zip(chars, limits))
