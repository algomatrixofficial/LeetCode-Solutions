/*
Brute Force

class Solution {
    func isPowerOfTwo(_ n: Int) -> Bool {
        if n <= 0 { return false }
        var x = n
        while x % 2 == 0 { x /= 2 }
        return x == 1
    }
}
*/

/*
Better Approach

class Solution {
    func isPowerOfTwo(_ n: Int) -> Bool {
        if n <= 0 { return false }
        if n == 1 { return true }
        return n % 2 == 0 && isPowerOfTwo(n / 2)
    }
}
*/

class Solution {
    func isPowerOfTwo(_ n: Int) -> Bool {
        return n > 0 && n & (n - 1) == 0
    }
}
