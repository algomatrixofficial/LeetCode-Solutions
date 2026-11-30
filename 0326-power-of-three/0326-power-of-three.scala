/*
Brute Force

object Solution {
    def isPowerOfThree(n: Int): Boolean = {
        if (n <= 0) return false
        var x = n
        while (x % 3 == 0) x /= 3
        x == 1
    }
}
*/

/*
Better Approach

object Solution {
    def isPowerOfThree(n: Int): Boolean = {
        if (n <= 0) false
        else if (n == 1) true
        else n % 3 == 0 && isPowerOfThree(n / 3)
    }
}
*/

object Solution {
    def isPowerOfThree(n: Int): Boolean = {
        n > 0 && 1162261467 % n == 0
    }
}
