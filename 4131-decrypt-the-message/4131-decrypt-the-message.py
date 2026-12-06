"""
Brute Force

class Solution:
    def decryptMessage(self, s: str) -> str:
        result = []
        for token in s.split(' '):
            letters, key = token.split('#')
            key = int(key) % 26
            word = list(letters)
            for i in range(len(word)):
                for _ in range(key):
                    word[i] = 'z' if word[i] == 'a' else chr(ord(word[i]) - 1)
            result.append(''.join(word))
        return ' '.join(result)
"""

"""
Better Approach

class Solution:
    def decryptMessage(self, s: str) -> str:
        words = []
        for token in s.split(' '):
            letters, key = token.split('#')
            shift = int(key) % 26
            words.append(''.join(chr(97 + (ord(c) - 97 - shift) % 26) for c in letters))
        return ' '.join(words)
"""

class Solution:
    def decryptMessage(self, s: str) -> str:
        result = []
        n, i = len(s), 0
        while i < n:
            start = i
            while s[i] != '#':
                i += 1
            end = i
            i += 1
            shift = 0
            while i < n and s[i] != ' ':
                shift = (shift * 10 + ord(s[i]) - 48) % 26
                i += 1
            if result:
                result.append(' ')
            for j in range(start, end):
                result.append(chr(97 + (ord(s[j]) - 97 - shift) % 26))
            i += 1
        return ''.join(result)
