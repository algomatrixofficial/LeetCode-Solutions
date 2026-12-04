"""
Brute Force

class Solution:
    def decodeString(self, s: str) -> str:
        while ']' in s:
            close = s.index(']')
            open_ = s.rindex('[', 0, close)
            start = open_
            while start > 0 and s[start - 1].isdigit():
                start -= 1
            k = int(s[start:open_])
            s = s[:start] + s[open_ + 1:close] * k + s[close + 1:]
        return s
"""

"""
Better Approach

class Solution:
    def decodeString(self, s: str) -> str:
        i = 0
        def decode():
            nonlocal i
            res = []
            while i < len(s) and s[i] != ']':
                if s[i].isdigit():
                    k = 0
                    while s[i].isdigit():
                        k = k * 10 + int(s[i])
                        i += 1
                    i += 1
                    inner = decode()
                    i += 1
                    res.append(inner * k)
                else:
                    res.append(s[i])
                    i += 1
            return ''.join(res)
        return decode()
"""

class Solution:
    def decodeString(self, s: str) -> str:
        stack = []
        cur = ''
        k = 0
        for c in s:
            if c.isdigit():
                k = k * 10 + int(c)
            elif c == '[':
                stack.append((cur, k))
                cur, k = '', 0
            elif c == ']':
                prev, times = stack.pop()
                cur = prev + cur * times
            else:
                cur += c
        return cur
