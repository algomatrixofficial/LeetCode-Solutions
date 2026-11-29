/*
Brute Force

class Solution {
    fun myPow(x: Double, n: Int): Double {
        var b = x
        var e = n.toLong()
        if (e < 0) {
            b = 1 / b
            e = -e
        }
        var ans = 1.0
        for (i in 0 until e) ans *= b
        return ans
    }
}
*/

/*
Better Approach

class Solution {
    fun power(x: Double, e: Long): Double {
        if (e == 0L) return 1.0
        val half = power(x, e / 2)
        return if (e % 2 == 1L) half * half * x else half * half
    }

    fun myPow(x: Double, n: Int): Double {
        val e = n.toLong()
        return if (e < 0) 1 / power(x, -e) else power(x, e)
    }
}
*/

class Solution {
    fun myPow(x: Double, n: Int): Double {
        var b = x
        var e = n.toLong()
        val neg = e < 0
        if (neg) e = -e
        var ans = 1.0
        while (e > 0) {
            if (e and 1L == 1L) ans *= b
            b *= b
            e = e shr 1
        }
        return if (neg) 1 / ans else ans
    }
}
