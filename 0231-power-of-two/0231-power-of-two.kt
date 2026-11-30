/*
Brute Force

class Solution {
    fun isPowerOfTwo(n: Int): Boolean {
        if (n <= 0) return false
        var x = n
        while (x % 2 == 0) x /= 2
        return x == 1
    }
}
*/

/*
Better Approach

class Solution {
    fun isPowerOfTwo(n: Int): Boolean {
        if (n <= 0) return false
        if (n == 1) return true
        return n % 2 == 0 && isPowerOfTwo(n / 2)
    }
}
*/

class Solution {
    fun isPowerOfTwo(n: Int): Boolean {
        return n > 0 && (n and (n - 1)) == 0
    }
}
