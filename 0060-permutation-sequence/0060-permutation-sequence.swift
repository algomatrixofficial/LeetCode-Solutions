/*
Brute Force

class Solution {
    func getPermutation(_ n: Int, _ k: Int) -> String {
        var a = Array(1...n)
        for _ in 1..<k {
            var i = n - 2
            while a[i] >= a[i + 1] { i -= 1 }
            var j = n - 1
            while a[j] <= a[i] { j -= 1 }
            a.swapAt(i, j)
            a[(i + 1)...].reverse()
        }
        return a.map(String.init).joined()
    }
}
*/

/*
Better Approach

class Solution {
    func getPermutation(_ n: Int, _ k: Int) -> String {
        var used = [Bool](repeating: false, count: n + 1)
        var count = 0
        var result = ""
        func dfs(_ path: String) -> Bool {
            if path.count == n {
                count += 1
                if count == k {
                    result = path
                    return true
                }
                return false
            }
            for d in 1...n where !used[d] {
                used[d] = true
                if dfs(path + String(d)) { return true }
                used[d] = false
            }
            return false
        }
        _ = dfs("")
        return result
    }
}
*/

class Solution {
    func getPermutation(_ n: Int, _ k: Int) -> String {
        var fact = [1]
        for i in 1...n { fact.append(fact[i - 1] * i) }
        var digits = Array(1...n)
        var rem = k - 1
        var res = ""
        for i in stride(from: n, through: 1, by: -1) {
            let idx = rem / fact[i - 1]
            rem %= fact[i - 1]
            res += String(digits.remove(at: idx))
        }
        return res
    }
}
