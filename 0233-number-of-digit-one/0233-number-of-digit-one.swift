/*
Brute Force

class Solution {
    func countDigitOne(_ n: Int) -> Int {
        var count = 0
        if n < 1 { return 0 }
        for i in 1...n {
            var x = i
            while x > 0 {
                if x % 10 == 1 { count += 1 }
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
    func countDigitOne(_ n: Int) -> Int {
        if n <= 0 { return 0 }
        if n < 10 { return 1 }
        var p = 1
        while p * 10 <= n { p *= 10 }
        let first = n / p, rest = n % p
        let lead = first == 1 ? rest + 1 : p
        return lead + first * countDigitOne(p - 1) + countDigitOne(rest)
    }
}
*/

class Solution {
    func countDigitOne(_ n: Int) -> Int {
        var count = 0
        var m = 1
        while m <= n {
            let a = n / m, b = n % m
            count += (a + 8) / 10 * m + (a % 10 == 1 ? b + 1 : 0)
            m *= 10
        }
        return count
    }
}
