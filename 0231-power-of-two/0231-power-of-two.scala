/*
Brute Force

object Solution {
    def isPowerOfTwo(n: Int): Boolean = {
        if (n <= 0) return false
        var x = n
        while (x % 2 == 0) x /= 2
        x == 1
    }
}
*/

/*
Better Approach

object Solution {
    def isPowerOfTwo(n: Int): Boolean = {
        if (n <= 0) false
        else if (n == 1) true
        else n % 2 == 0 && isPowerOfTwo(n / 2)
    }
}
*/

object Solution {
    def isPowerOfTwo(n: Int): Boolean = {
        n > 0 && (n & (n - 1)) == 0
    }
}
