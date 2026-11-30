"""
Brute Force

class Solution:
    def calculate(self, s: str) -> int:
        i = 0
        def parse():
            nonlocal i
            res, sign = 0, 1
            while i < len(s):
                c = s[i]
                if c.isdigit():
                    num = 0
                    while i < len(s) and s[i].isdigit():
                        num = num * 10 + int(s[i])
                        i += 1
                    res += sign * num
                    continue
                if c == '+':
                    sign = 1
                elif c == '-':
                    sign = -1
                elif c == '(':
                    i += 1
                    res += sign * parse()
                    continue
                elif c == ')':
                    i += 1
                    return res
                i += 1
            return res
        return parse()
"""

"""
Better Approach

class Solution:
    def calculate(self, s: str) -> int:
        signs = [1]
        sign, res, i = 1, 0, 0
        while i < len(s):
            c = s[i]
            if c == '+':
                sign = signs[-1]
            elif c == '-':
                sign = -signs[-1]
            elif c == '(':
                signs.append(sign)
            elif c == ')':
                signs.pop()
            elif c.isdigit():
                num = 0
                while i < len(s) and s[i].isdigit():
                    num = num * 10 + int(s[i])
                    i += 1
                res += sign * num
                continue
            i += 1
        return res
"""

class Solution:
    def calculate(self, s: str) -> int:
        stack = []
        res, sign, num = 0, 1, 0
        for c in s:
            if c.isdigit():
                num = num * 10 + int(c)
            elif c in '+-':
                res += sign * num
                num = 0
                sign = 1 if c == '+' else -1
            elif c == '(':
                stack.append(res)
                stack.append(sign)
                res, sign = 0, 1
            elif c == ')':
                res += sign * num
                num = 0
                res *= stack.pop()
                res += stack.pop()
        return res + sign * num
