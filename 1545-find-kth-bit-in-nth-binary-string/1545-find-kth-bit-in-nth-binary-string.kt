/*
Brute Force

class Solution {
    fun findKthBit(n: Int, k: Int): Char {
        var s = StringBuilder("0")
        for (i in 2..n) {
            val inv = StringBuilder()
            for (j in s.length - 1 downTo 0) inv.append(if (s[j] == '0') '1' else '0')
            s.append('1').append(inv)
        }
        return s[k - 1]
    }
}
*/

/*
Better Approach

class Solution {
    fun findKthBit(n: Int, k: Int): Char {
        if (n == 1) return '0'
        val mid = 1 shl (n - 1)
        if (k == mid) return '1'
        if (k < mid) return findKthBit(n - 1, k)
        return if (findKthBit(n - 1, 2 * mid - k) == '0') '1' else '0'
    }
}
*/

class Solution {
    fun findKthBit(n: Int, k: Int): Char {
        if ((k and 1) == 1) return '0' + ((k shr 1) and 1)
        val odd = k / (k and -k)
        return '0' + (1 - ((odd shr 1) and 1))
    }
}
