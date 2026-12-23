"""
Brute Force

class Solution:
    def extremumRatioSum(self, nums: list[int]) -> int:
        n = len(nums)
        total = 0
        for i in range(n):
            mx = mn = nums[i]
            for j in range(i, n):
                if nums[j] > mx:
                    mx = nums[j]
                if nums[j] < mn:
                    mn = nums[j]
                total += mx // mn
        return total
"""

class Solution:
    def extremumRatioSum(self, nums: list[int]) -> int:
        a = nums
        n = len(a)
        sp = [a[:]]
        j = 1
        while (1 << j) <= n:
            prev = sp[-1]
            h = 1 << (j - 1)
            sp.append([x if x > y else y for x, y in zip(prev, prev[h:])])
            j += 1

        def rmax(l, r):
            k = (r - l + 1).bit_length() - 1
            x, y = sp[k][l], sp[k][r - (1 << k) + 1]
            return x if x > y else y

        pl = [-1] * n
        nr = [n] * n
        st = []
        for i in range(n):
            while st and a[st[-1]] > a[i]:
                nr[st.pop()] = i
            pl[i] = st[-1] if st else -1
            st.append(i)
        total = 0
        for i in range(n):
            v = a[i]
            L, R = pl[i], nr[i]
            tot = (i - L) * (R - i)
            total += tot
            lmax = rmax(L + 1, i - 1) if i - 1 > L else 0
            rmx = rmax(i + 1, R - 1) if R - 1 > i else 0
            top = lmax if lmax > rmx else rmx
            x = v + v
            p, q = i - 1, i + 1
            while x <= top:
                if x <= lmax:
                    b = 0
                    while p - (1 << b) + 1 > L and sp[b][p - (1 << b) + 1] < x:
                        p -= 1 << b
                        b += 1
                    while b > 0:
                        b -= 1
                        s = p - (1 << b) + 1
                        if s > L and sp[b][s] < x:
                            p = s - 1
                    lp = p
                else:
                    lp = L
                if x <= rmx:
                    b = 0
                    while q + (1 << b) - 1 < R and sp[b][q] < x:
                        q += 1 << b
                        b += 1
                    while b > 0:
                        b -= 1
                        if q + (1 << b) - 1 < R and sp[b][q] < x:
                            q += 1 << b
                    rq = q
                else:
                    rq = R
                total += tot - (i - lp) * (rq - i)
                x += v
        return total
