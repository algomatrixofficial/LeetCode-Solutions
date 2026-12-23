/*
Brute Force

object Solution {
    def findKthBit(n: Int, k: Int): Char = {
        var s = "0"
        for (_ <- 2 to n) {
            val inv = s.reverse.map(c => if (c == '0') '1' else '0')
            s = s + "1" + inv
        }
        s(k - 1)
    }
}
*/

/*
Better Approach

object Solution {
    def findKthBit(n: Int, k: Int): Char = {
        if (n == 1) return '0'
        val mid = 1 << (n - 1)
        if (k == mid) '1'
        else if (k < mid) findKthBit(n - 1, k)
        else if (findKthBit(n - 1, 2 * mid - k) == '0') '1'
        else '0'
    }
}
*/

object Solution {
    def findKthBit(n: Int, k: Int): Char = {
        if ((k & 1) == 1) ('0' + ((k >> 1) & 1)).toChar
        else {
            val odd = k / (k & -k)
            ('0' + (1 - ((odd >> 1) & 1))).toChar
        }
    }
}
