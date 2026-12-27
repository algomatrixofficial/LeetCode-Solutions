/*
Brute Force

class Solution {
    func findPermutationDifference(_ s: String, _ t: String) -> Int {
        let a = Array(s.utf8), b = Array(t.utf8)
        let n = a.count
        var used = [Bool](repeating: false, count: n)
        var total = 0
        for i in 0..<n {
            for j in 0..<n where !used[j] && b[j] == a[i] {
                used[j] = true
                total += abs(i - j)
                break
            }
        }
        return total
    }
}
*/

class Solution {
    func findPermutationDifference(_ s: String, _ t: String) -> Int {
        let a = Array(s.utf8), b = Array(t.utf8)
        let n = a.count
        var cnt = [Int](repeating: 0, count: 27)
        for j in 0..<n { cnt[Int(b[j]) - 96] += 1 }
        for c in 0..<26 { cnt[c + 1] += cnt[c] }
        var pos = [Int](repeating: 0, count: n)
        var fill = cnt
        for j in 0..<n {
            let c = Int(b[j]) - 97
            pos[fill[c]] = j
            fill[c] += 1
        }
        var ptr = cnt
        var total = 0
        for i in 0..<n {
            let c = Int(a[i]) - 97
            total += abs(i - pos[ptr[c]])
            ptr[c] += 1
        }
        return total
    }
}
