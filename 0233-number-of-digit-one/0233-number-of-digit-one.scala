/*
Brute Force

object Solution {
    def countDigitOne(n: Int): Int = {
        (1 to n).map(_.toString.count(_ == '1')).sum
    }
}
*/

/*
Better Approach

object Solution {
    def f(n: Long): Long = {
        if (n <= 0) return 0
        if (n < 10) return 1
        var p = 1L
        while (p * 10 <= n) p *= 10
        val first = n / p
        val rest = n % p
        val lead = if (first == 1) rest + 1 else p
        lead + first * f(p - 1) + f(rest)
    }

    def countDigitOne(n: Int): Int = f(n.toLong).toInt
}
*/

object Solution {
    def countDigitOne(n: Int): Int = {
        var count = 0L
        var m = 1L
        while (m <= n) {
            val a = n / m
            val b = n % m
            count += (a + 8) / 10 * m + (if (a % 10 == 1) b + 1 else 0)
            m *= 10
        }
        count.toInt
    }
}
