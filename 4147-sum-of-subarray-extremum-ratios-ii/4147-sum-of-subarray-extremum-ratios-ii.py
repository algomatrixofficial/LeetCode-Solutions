"""
Brute Force

class Solution:
    def extremumRatioSum(self, nums: list[int]) -> float:
        n = len(nums)
        total = 0.0
        for i in range(n):
            mx = mn = nums[i]
            for j in range(i, n):
                if nums[j] > mx:
                    mx = nums[j]
                if nums[j] < mn:
                    mn = nums[j]
                total += mx / mn
        return total
"""

class Solution:
    def extremumRatioSum(self, nums: list[int]) -> float:
        a = nums

        def solve(lo, hi):
            if lo == hi:
                return 1.0
            mid = (lo + hi) // 2
            res = solve(lo, mid) + solve(mid + 1, hi)
            m = hi - mid
            rmx = [0] * m
            rmn = [0] * m
            pmx = [0.0] * (m + 1)
            pinv = [0.0] * (m + 1)
            prat = [0.0] * (m + 1)
            cx, cn = 0, float('inf')
            for t in range(m):
                v = a[mid + 1 + t]
                if v > cx:
                    cx = v
                if v < cn:
                    cn = v
                rmx[t] = cx
                rmn[t] = cn
                pmx[t + 1] = pmx[t] + cx
                pinv[t + 1] = pinv[t] + 1.0 / cn
                prat[t + 1] = prat[t] + cx / cn
            p1 = p2 = 0
            lx, ln = 0, float('inf')
            tail = prat[m]
            for i in range(mid, lo - 1, -1):
                v = a[i]
                if v > lx:
                    lx = v
                if v < ln:
                    ln = v
                while p1 < m and rmx[p1] <= lx:
                    p1 += 1
                while p2 < m and rmn[p2] >= ln:
                    p2 += 1
                if p1 < p2:
                    res += p1 * lx / ln + (pmx[p2] - pmx[p1]) / ln + tail - prat[p2]
                else:
                    res += p2 * lx / ln + lx * (pinv[p1] - pinv[p2]) + tail - prat[p1]
            return res

        return solve(0, len(a) - 1)
