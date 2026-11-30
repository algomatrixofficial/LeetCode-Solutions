/*
Brute Force

class Solution {
    fun isPowerOfThree(n: Int): Boolean {
        if (n <= 0) return false
        var x = n
        while (x % 3 == 0) x /= 3
        return x == 1
    }
}
*/

/*
Better Approach

class Solution {
    fun isPowerOfThree(n: Int): Boolean {
        if (n <= 0) return false
        if (n == 1) return true
        return n % 3 == 0 && isPowerOfThree(n / 3)
    }
}
*/

class Solution {
    fun isPowerOfThree(n: Int): Boolean {
        return n > 0 && 1162261467 % n == 0
    }
}
