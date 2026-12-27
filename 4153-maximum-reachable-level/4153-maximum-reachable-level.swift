/*
Brute Force

class Solution {
    func maxLevel(_ x: Int, _ fastRate: Int, _ slowRate: Int, _ t: Int) -> Int {
        var level = x, time = t
        while level < 100 {
            let cost = level < 70 ? fastRate : slowRate
            if time < cost { break }
            time -= cost
            level += 1
        }
        return level
    }
}
*/

class Solution {
    func maxLevel(_ x: Int, _ fastRate: Int, _ slowRate: Int, _ t: Int) -> Int {
        var level = x, time = t
        if level < 70 {
            let k = min(70 - level, time / fastRate)
            level += k
            time -= k * fastRate
        }
        if level >= 70 { level += min(100 - level, time / slowRate) }
        return level
    }
}
