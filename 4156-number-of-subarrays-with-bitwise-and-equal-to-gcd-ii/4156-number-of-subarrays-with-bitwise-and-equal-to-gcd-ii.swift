/*
Brute Force

class Solution {
    func gcd(_ x: Int, _ y: Int) -> Int {
        var a = x, b = y
        while b != 0 { (a, b) = (b, a % b) }
        return a
    }

    func countSubarrays(_ nums: [Int], _ queries: [[Int]]) -> [Int] {
        var ans = [Int]()
        for q in queries {
            var count = 0
            for i in q[0]...q[1] {
                var a = nums[i], g = nums[i]
                for j in i...q[1] {
                    a &= nums[j]
                    g = gcd(g, nums[j])
                    if a == g { count += 1 }
                }
            }
            ans.append(count)
        }
        return ans
    }
}
*/

class Solution {
    func gcd(_ x: Int, _ y: Int) -> Int {
        var a = x, b = y
        while b != 0 { (a, b) = (b, a % b) }
        return a
    }

    func countSubarrays(_ nums: [Int], _ queries: [[Int]]) -> [Int] {
        let n = nums.count
        var b1 = [Int](repeating: 0, count: n + 2), b2 = b1
        func add(_ b: inout [Int], _ idx: Int, _ v: Int) {
            var i = idx + 1
            while i <= n + 1 {
                b[i] += v
                i += i & -i
            }
        }
        func prefixSum(_ idx: Int) -> Int {
            if idx < 0 { return 0 }
            var s1 = 0, s2 = 0, i = idx + 1
            while i > 0 {
                s1 += b1[i]
                s2 += b2[i]
                i -= i & -i
            }
            return s1 * (idx + 1) - s2
        }
        var byRight = [[Int]](repeating: [], count: n)
        for (k, q) in queries.enumerated() { byRight[q[1]].append(k) }
        var ans = [Int](repeating: 0, count: queries.count)
        var groups = [[Int]]()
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
            for gr in groups where gr[0] == gr[1] {
                add(&b1, gr[2], 1)
                add(&b1, gr[3] + 1, -1)
                add(&b2, gr[2], gr[2])
                add(&b2, gr[3] + 1, -(gr[3] + 1))
            }
            for k in byRight[j] { ans[k] = prefixSum(j) - prefixSum(queries[k][0] - 1) }
        }
        return ans
    }
}
