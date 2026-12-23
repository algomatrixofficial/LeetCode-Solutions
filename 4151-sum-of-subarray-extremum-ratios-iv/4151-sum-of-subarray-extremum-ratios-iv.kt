/*
Brute Force

class Solution {
    fun extremumRatioSum(nums: IntArray): Long {
        val n = nums.size
        var total = 0L
        for (i in 0 until n) {
            var mx = nums[i]
            var mn = nums[i]
            for (j in i until n) {
                mx = maxOf(mx, nums[j])
                mn = minOf(mn, nums[j])
                total += mx / mn
            }
        }
        return total
    }
}
*/

class Solution {
    fun extremumRatioSum(a: IntArray): Long {
        val n = a.size
        val sp = mutableListOf(a.copyOf())
        var j = 1
        while ((1 shl j) <= n) {
            val prev = sp[j - 1]
            val h = 1 shl (j - 1)
            sp.add(IntArray(n - (1 shl j) + 1) { maxOf(prev[it], prev[it + h]) })
            j++
        }
        fun rmax(l: Int, r: Int): Int {
            val k = 31 - Integer.numberOfLeadingZeros(r - l + 1)
            return maxOf(sp[k][l], sp[k][r - (1 shl k) + 1])
        }
        val pl = IntArray(n) { -1 }
        val nr = IntArray(n) { n }
        val st = IntArray(n)
        var sz = 0
        for (i in 0 until n) {
            while (sz > 0 && a[st[sz - 1]] > a[i]) nr[st[--sz]] = i
            pl[i] = if (sz == 0) -1 else st[sz - 1]
            st[sz++] = i
        }
        var total = 0L
        for (i in 0 until n) {
            val v = a[i].toLong()
            val L = pl[i]
            val R = nr[i]
            val tot = (i - L).toLong() * (R - i)
            total += tot
            val lmax = if (i - 1 > L) rmax(L + 1, i - 1).toLong() else 0L
            val rmx = if (R - 1 > i) rmax(i + 1, R - 1).toLong() else 0L
            val top = maxOf(lmax, rmx)
            var p = i - 1
            var q = i + 1
            var x = 2 * v
            while (x <= top) {
                var lp = L
                var rq = R
                if (x <= lmax) {
                    var b = 0
                    while (p - (1 shl b) + 1 > L && sp[b][p - (1 shl b) + 1] < x) {
                        p -= 1 shl b
                        b++
                    }
                    while (b > 0) {
                        b--
                        val s = p - (1 shl b) + 1
                        if (s > L && sp[b][s] < x) p = s - 1
                    }
                    lp = p
                }
                if (x <= rmx) {
                    var b = 0
                    while (q + (1 shl b) - 1 < R && sp[b][q] < x) {
                        q += 1 shl b
                        b++
                    }
                    while (b > 0) {
                        b--
                        if (q + (1 shl b) - 1 < R && sp[b][q] < x) q += 1 shl b
                    }
                    rq = q
                }
                total += tot - (i - lp).toLong() * (rq - i)
                x += v
            }
        }
        return total
    }
}
