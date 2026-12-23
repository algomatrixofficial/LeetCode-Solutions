/*
Brute Force

object Solution {
    def extremumRatioSum(nums: Array[Int]): Double = {
        val n = nums.length
        var total = 0.0
        for (i <- 0 until n) {
            var mx = nums(i)
            var mn = nums(i)
            for (j <- i until n) {
                mx = math.max(mx, nums(j))
                mn = math.min(mn, nums(j))
                total += mx.toDouble / mn
            }
        }
        total
    }
}
*/

object Solution {
    def solve(a: Array[Int], lo: Int, hi: Int): Double = {
        if (lo == hi) return 1.0
        val mid = (lo + hi) / 2
        var res = solve(a, lo, mid) + solve(a, mid + 1, hi)
        val m = hi - mid
        val rmx = new Array[Int](m)
        val rmn = new Array[Int](m)
        val pmx = new Array[Double](m + 1)
        val pinv = new Array[Double](m + 1)
        val prat = new Array[Double](m + 1)
        var cx = 0
        var cn = Int.MaxValue
        for (t <- 0 until m) {
            cx = math.max(cx, a(mid + 1 + t))
            cn = math.min(cn, a(mid + 1 + t))
            rmx(t) = cx
            rmn(t) = cn
            pmx(t + 1) = pmx(t) + cx
            pinv(t + 1) = pinv(t) + 1.0 / cn
            prat(t + 1) = prat(t) + cx.toDouble / cn
        }
        var p1 = 0
        var p2 = 0
        var lx = 0
        var ln = Int.MaxValue
        for (i <- mid to lo by -1) {
            lx = math.max(lx, a(i))
            ln = math.min(ln, a(i))
            while (p1 < m && rmx(p1) <= lx) p1 += 1
            while (p2 < m && rmn(p2) >= ln) p2 += 1
            val x = math.min(p1, p2)
            val y = math.max(p1, p2)
            res += x.toDouble * lx / ln
            res += (if (p1 < p2) (pmx(y) - pmx(x)) / ln else lx * (pinv(y) - pinv(x)))
            res += prat(m) - prat(y)
        }
        res
    }

    def extremumRatioSum(nums: Array[Int]): Double = solve(nums, 0, nums.length - 1)
}
