/*
Brute Force

class Solution {
    fun extremumRatioSum(nums: IntArray): Double {
        val n = nums.size
        var total = 0.0
        for (i in 0 until n) {
            var mx = nums[i]
            var mn = nums[i]
            for (j in i until n) {
                mx = maxOf(mx, nums[j])
                mn = minOf(mn, nums[j])
                total += mx.toDouble() / mn
            }
        }
        return total
    }
}
*/

class Solution {
    lateinit var a: IntArray

    fun solve(lo: Int, hi: Int): Double {
        if (lo == hi) return 1.0
        val mid = (lo + hi) / 2
        var res = solve(lo, mid) + solve(mid + 1, hi)
        val m = hi - mid
        val rmx = IntArray(m)
        val rmn = IntArray(m)
        val pmx = DoubleArray(m + 1)
        val pinv = DoubleArray(m + 1)
        val prat = DoubleArray(m + 1)
        var cx = 0
        var cn = Int.MAX_VALUE
        for (t in 0 until m) {
            cx = maxOf(cx, a[mid + 1 + t])
            cn = minOf(cn, a[mid + 1 + t])
            rmx[t] = cx
            rmn[t] = cn
            pmx[t + 1] = pmx[t] + cx
            pinv[t + 1] = pinv[t] + 1.0 / cn
            prat[t + 1] = prat[t] + cx.toDouble() / cn
        }
        var p1 = 0
        var p2 = 0
        var lx = 0
        var ln = Int.MAX_VALUE
        for (i in mid downTo lo) {
            lx = maxOf(lx, a[i])
            ln = minOf(ln, a[i])
            while (p1 < m && rmx[p1] <= lx) p1++
            while (p2 < m && rmn[p2] >= ln) p2++
            val x = minOf(p1, p2)
            val y = maxOf(p1, p2)
            res += x.toDouble() * lx / ln
            res += if (p1 < p2) (pmx[y] - pmx[x]) / ln else lx * (pinv[y] - pinv[x])
            res += prat[m] - prat[y]
        }
        return res
    }

    fun extremumRatioSum(nums: IntArray): Double {
        a = nums
        return solve(0, a.size - 1)
    }
}
