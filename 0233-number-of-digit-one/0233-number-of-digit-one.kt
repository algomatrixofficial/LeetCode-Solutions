/*
Brute Force

class Solution {
    fun countDigitOne(n: Int): Int {
        var count = 0
        for (i in 1..n) {
            var x = i
            while (x > 0) {
                if (x % 10 == 1) count++
                x /= 10
            }
        }
        return count
    }
}
*/

/*
Better Approach

class Solution {
    fun f(n: Long): Long {
        if (n <= 0) return 0
        if (n < 10) return 1
        var p = 1L
        while (p * 10 <= n) p *= 10
        val first = n / p
        val rest = n % p
        val lead = if (first == 1L) rest + 1 else p
        return lead + first * f(p - 1) + f(rest)
    }

    fun countDigitOne(n: Int): Int = f(n.toLong()).toInt()
}
*/

class Solution {
    fun countDigitOne(n: Int): Int {
        var count = 0L
        var m = 1L
        while (m <= n) {
            val a = n / m
            val b = n % m
            count += (a + 8) / 10 * m + if (a % 10 == 1L) b + 1 else 0L
            m *= 10
        }
        return count.toInt()
    }
}
