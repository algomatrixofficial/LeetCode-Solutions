/*
Brute Force

class Solution {
    func gcd(_ x: Int, _ y: Int) -> Int {
        var a = x, b = y
        while b != 0 { (a, b) = (b, a % b) }
        return a
    }

    func countSubarrays(_ nums: [Int]) -> Int {
        let n = nums.count
        var count = 0
        for i in 0..<n {
            var a = nums[i], g = nums[i]
            for j in i..<n {
                a &= nums[j]
                g = gcd(g, nums[j])
                if a == g { count += 1 }
            }
        }
        return count
    }
}
*/

class Solution {
    func gcd(_ x: Int, _ y: Int) -> Int {
        var a = x, b = y
        while b != 0 { (a, b) = (b, a % b) }
        return a
    }

    func countSubarrays(_ nums: [Int]) -> Int {
        var groups = [[Int]]()
        var count = 0
        for (j, x) in nums.enumerated() {
            var next = [[Int]]()
            for gr in groups {
                let a = gr[0] & x, g = gcd(gr[1], x)
                if let last = next.last, last[0] == a, last[1] == g { next[next.count - 1][3] = gr[3] }
                else { next.append([a, g, gr[2], gr[3]]) }
            }
            if let last = next.last, last[0] == x, last[1] == x { next[next.count - 1][3] = j }
            else { next.append([x, x, j, j]) }
            groups = next
            for gr in groups where gr[0] == gr[1] { count += gr[3] - gr[2] + 1 }
        }
        return count
    }
}
