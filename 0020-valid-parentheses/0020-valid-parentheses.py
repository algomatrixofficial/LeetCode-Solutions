"""
Brute Force

class Solution:
    def isValid(self, s: str) -> bool:
        found = True
        while found:
            found = False
            for i in range(len(s) - 1):
                if s[i:i + 2] in ("()", "[]", "{}"):
                    s = s[:i] + s[i + 2:]
                    found = True
                    break
        return len(s) == 0
"""

"""
Better Approach

class Solution:
    def isValid(self, s: str) -> bool:
        stack = []
        for val in s:
            if val in "([{":
                stack.append(val)
            else:
                if not stack:
                    return False
                if stack.pop() + val not in ("()", "[]", "{}"):
                    return False
        return not stack
"""

class Solution:
    def isValid(self, s: str) -> bool:
        if len(s) % 2 == 1:
            return False
        stack = []
        for val in s:
            if val == '(':
                stack.append(')')
            elif val == '[':
                stack.append(']')
            elif val == '{':
                stack.append('}')
            elif not stack or stack.pop() != val:
                return False
        return not stack
