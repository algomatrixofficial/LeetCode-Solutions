/*
Brute Force

class Solution {
    func calculateScore(_ word: String, _ chars: String, _ limits: [Int]) -> Int {
        let cs = Array(chars)
        var score = 0
        for i in 0..<cs.count {
            var used = 0
            for c in word where c == cs[i] && used < limits[i] {
                used += 1
                score += 1
            }
        }
        return score
    }
}
*/

class Solution {
    func calculateScore(_ word: String, _ chars: String, _ limits: [Int]) -> Int {
        var cnt = [Character: Int]()
        for c in word { cnt[c, default: 0] += 1 }
        var score = 0
        for (i, c) in chars.enumerated() { score += min(cnt[c, default: 0], limits[i]) }
        return score
    }
}
