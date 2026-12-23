/*
Brute Force

class Solution {
    func findKthBit(_ n: Int, _ k: Int) -> Character {
        var s: [Character] = ["0"]
        if n >= 2 {
            for _ in 2...n {
                let inv: [Character] = s.reversed().map { $0 == "0" ? "1" : "0" }
                s = s + ["1"] + inv
            }
        }
        return s[k - 1]
    }
}
*/

/*
Better Approach

class Solution {
    func findKthBit(_ n: Int, _ k: Int) -> Character {
        if n == 1 { return "0" }
        let mid = 1 << (n - 1)
        if k == mid { return "1" }
        if k < mid { return findKthBit(n - 1, k) }
        return findKthBit(n - 1, 2 * mid - k) == "0" ? "1" : "0"
    }
}
*/

class Solution {
    func findKthBit(_ n: Int, _ k: Int) -> Character {
        if k & 1 == 1 { return (k >> 1) & 1 == 1 ? "1" : "0" }
        let odd = k / (k & -k)
        return (odd >> 1) & 1 == 1 ? "0" : "1"
    }
}
