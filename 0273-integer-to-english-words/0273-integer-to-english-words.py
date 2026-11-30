"""
Brute Force

class Solution:
    def numberToWords(self, num: int) -> str:
        units = [(1000000000, "Billion"), (1000000, "Million"), (1000, "Thousand"), (100, "Hundred"),
                 (90, "Ninety"), (80, "Eighty"), (70, "Seventy"), (60, "Sixty"), (50, "Fifty"),
                 (40, "Forty"), (30, "Thirty"), (20, "Twenty"), (19, "Nineteen"), (18, "Eighteen"),
                 (17, "Seventeen"), (16, "Sixteen"), (15, "Fifteen"), (14, "Fourteen"), (13, "Thirteen"),
                 (12, "Twelve"), (11, "Eleven"), (10, "Ten"), (9, "Nine"), (8, "Eight"), (7, "Seven"),
                 (6, "Six"), (5, "Five"), (4, "Four"), (3, "Three"), (2, "Two"), (1, "One")]
        def go(n):
            for v, w in units:
                if n >= v:
                    res = (go(n // v) + " " if v >= 100 else "") + w
                    if n % v:
                        res += " " + go(n % v)
                    return res
            return ""
        return "Zero" if num == 0 else go(num)
"""

"""
Better Approach

class Solution:
    def numberToWords(self, num: int) -> str:
        below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten",
                   "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"]
        tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"]
        def helper(n):
            if n == 0:
                return ""
            if n < 20:
                return below20[n]
            if n < 100:
                return tens[n // 10] + (" " + below20[n % 10] if n % 10 else "")
            for v, w in ((1000000000, "Billion"), (1000000, "Million"), (1000, "Thousand"), (100, "Hundred")):
                if n >= v:
                    head = below20[n // v] if v == 100 else helper(n // v)
                    return head + " " + w + (" " + helper(n % v) if n % v else "")
        return "Zero" if num == 0 else helper(num)
"""

class Solution:
    def numberToWords(self, num: int) -> str:
        if num == 0:
            return "Zero"
        below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten",
                   "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"]
        tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"]
        scales = ["", "Thousand", "Million", "Billion"]
        parts = []
        idx = 0
        while num > 0:
            chunk = num % 1000
            if chunk:
                words = []
                if chunk >= 100:
                    words += [below20[chunk // 100], "Hundred"]
                r = chunk % 100
                if r >= 20:
                    words.append(tens[r // 10])
                    if r % 10:
                        words.append(below20[r % 10])
                elif r > 0:
                    words.append(below20[r])
                if idx > 0:
                    words.append(scales[idx])
                parts.append(" ".join(words))
            num //= 1000
            idx += 1
        return " ".join(reversed(parts))
