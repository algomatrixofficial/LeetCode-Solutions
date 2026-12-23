/*
Brute Force

object Solution {
    def extremumRatioSum(nums: Array[Int]): Long = {
        val n = nums.length
        var total = 0L
        for (i <- 0 until n) {
            var mx = nums(i)
            var mn = nums(i)
            for (j <- i until n) {
                mx = math.max(mx, nums(j))
                mn = math.min(mn, nums(j))
                total += mx / mn
            }
        }
        total
    }
}
*/

object Solution {
    def extremumRatioSum(a: Array[Int]): Long = {
        val n = a.length
        val sp = scala.collection.mutable.ArrayBuffer(a.clone())
        var j = 1
        while ((1 << j) <= n) {
            val prev = sp(j - 1)
            val h = 1 << (j - 1)
            sp += Array.tabulate(n - (1 << j) + 1)(i => math.max(prev(i), prev(i + h)))
            j += 1
        }
        def rmax(l: Int, r: Int): Int = {
            val k = 31 - Integer.numberOfLeadingZeros(r - l + 1)
            math.max(sp(k)(l), sp(k)(r - (1 << k) + 1))
        }
        val pl = Array.fill(n)(-1)
        val nr = Array.fill(n)(n)
        val st = new Array[Int](n)
        var top = 0
        for (i <- 0 until n) {
            while (top > 0 && a(st(top - 1)) > a(i)) {
                top -= 1
                nr(st(top)) = i
            }
            pl(i) = if (top > 0) st(top - 1) else -1
            st(top) = i
            top += 1
        }
        var total = 0L
        for (i <- 0 until n) {
            val v = a(i).toLong
            val L = pl(i)
            val R = nr(i)
            val tot = (i - L).toLong * (R - i)
            total += tot
            val lmax = if (i - 1 > L) rmax(L + 1, i - 1).toLong else 0L
            val rmx = if (R - 1 > i) rmax(i + 1, R - 1).toLong else 0L
            val hi = math.max(lmax, rmx)
            var p = i - 1
            var q = i + 1
            var x = 2 * v
            while (x <= hi) {
                var lp = L
                var rq = R
                if (x <= lmax) {
                    var b = 0
                    while (p - (1 << b) + 1 > L && sp(b)(p - (1 << b) + 1) < x) {
                        p -= 1 << b
                        b += 1
                    }
                    while (b > 0) {
                        b -= 1
                        val s = p - (1 << b) + 1
                        if (s > L && sp(b)(s) < x) p = s - 1
                    }
                    lp = p
                }
                if (x <= rmx) {
                    var b = 0
                    while (q + (1 << b) - 1 < R && sp(b)(q) < x) {
                        q += 1 << b
                        b += 1
                    }
                    while (b > 0) {
                        b -= 1
                        if (q + (1 << b) - 1 < R && sp(b)(q) < x) q += 1 << b
                    }
                    rq = q
                }
                total += tot - (i - lp).toLong * (rq - i)
                x += v
            }
        }
        total
    }
}
