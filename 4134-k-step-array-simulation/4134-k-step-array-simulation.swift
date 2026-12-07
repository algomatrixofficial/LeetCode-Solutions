/*
Brute Force

class Solution {
    func simulateArray(_ nums: [Int], _ k: Int) -> [Int] {
        var a = nums
        let n = a.count
        for _ in 0..<k {
            var updated = a
            for i in 0..<n {
                if i > 0 && a[i] > a[i - 1] { updated[i] += 1 }
                if i < n - 1 && a[i] <= a[i + 1] { updated[i] -= 1 }
            }
            a = updated
        }
        return a
    }
}
*/

/*
Better Approach

class Solution {
    func simulateArray(_ nums: [Int], _ k: Int) -> [Int] {
        let n = nums.count
        var cur = nums, nxt = [Int](repeating: 0, count: n)
        for _ in 0..<k {
            for i in 0..<n {
                var d = 0
                if i > 0 && cur[i] > cur[i - 1] { d += 1 }
                if i < n - 1 && cur[i] <= cur[i + 1] { d -= 1 }
                nxt[i] = cur[i] + d
            }
            swap(&cur, &nxt)
        }
        return cur
    }
}
*/

class Solution {
    func simulateArray(_ nums: [Int], _ k: Int) -> [Int] {
        var a = nums
        let n = a.count
        for _ in 0..<k {
            var prev = a[0]
            for i in 0..<n {
                let cur = a[i]
                var d = 0
                if i > 0 && cur > prev { d += 1 }
                if i < n - 1 && cur <= a[i + 1] { d -= 1 }
                prev = cur
                a[i] = cur + d
            }
        }
        return a
    }
}
