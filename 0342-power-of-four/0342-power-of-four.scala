/*
Brute Force

object Solution {
    def isPowerOfFour(n: Int): Boolean = {
        if (n <= 0) return false
        var x = n
        while (x % 4 == 0) x /= 4
        x == 1
    }
}
*/

/*
Better Approach

object Solution {
    def isPowerOfFour(n: Int): Boolean = {
        if (n <= 0) false
        else if (n == 1) true
        else n % 4 == 0 && isPowerOfFour(n / 4)
    }
}
*/

object Solution {
    def isPowerOfFour(n: Int): Boolean = {
        n > 0 && (n & (n - 1)) == 0 && (n & 0x55555555) != 0
    }
}
