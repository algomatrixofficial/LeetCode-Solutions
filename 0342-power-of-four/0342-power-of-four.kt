/*
Brute Force

class Solution {
    fun isPowerOfFour(n: Int): Boolean {
        if (n <= 0) return false
        var x = n
        while (x % 4 == 0) x /= 4
        return x == 1
    }
}
*/

/*
Better Approach

class Solution {
    fun isPowerOfFour(n: Int): Boolean {
        if (n <= 0) return false
        if (n == 1) return true
        return n % 4 == 0 && isPowerOfFour(n / 4)
    }
}
*/

class Solution {
    fun isPowerOfFour(n: Int): Boolean {
        return n > 0 && (n and (n - 1)) == 0 && (n and 0x55555555) != 0
    }
}
