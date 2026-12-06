/*
Brute Force

class Solution {
    var order: [Int] = []
    var used: [Bool] = []

    func build(_ nums: [Int], _ sum: Int, _ k: Int) -> Bool {
        if order.count == nums.count { return true }
        for i in 0..<nums.count {
            if used[i] || sum + nums[i] == k { continue }
            used[i] = true
            order.append(nums[i])
            if build(nums, sum + nums[i], k) { return true }
            order.removeLast()
            used[i] = false
        }
        return false
    }

    func rearrangeArray(_ nums: [Int], _ k: Int) -> [Int] {
        used = [Bool](repeating: false, count: nums.count)
        return build(nums, 0, k) ? order : []
    }
}
*/

/*
Better Approach

class Solution {
    func valid(_ a: [Int], _ k: Int) -> Bool {
        var sum = 0
        for x in a {
            sum += x
            if sum == k { return false }
        }
        return true
    }

    func rearrangeArray(_ nums: [Int], _ k: Int) -> [Int] {
        var a = nums.sorted()
        if valid(a, k) { return a }
        let n = a.count
        for i in 0..<n {
            for j in (i + 1)..<max(i + 1, n) {
                a.swapAt(i, j)
                if valid(a, k) { return a }
                a.swapAt(i, j)
            }
        }
        for j in 0..<n {
            var b = a
            let v = b.remove(at: j)
            b.append(v)
            if valid(b, k) { return b }
        }
        return []
    }
}
*/

class Solution {
    func rearrangeArray(_ nums: [Int], _ k: Int) -> [Int] {
        var a = nums.sorted()
        let n = a.count
        if a.reduce(0, +) == k { return [] }
        var sum = 0
        for i in 0..<n {
            sum += a[i]
            if sum > k { break }
            if sum < k { continue }
            for j in (i + 1)..<max(i + 1, n) where a[j] != a[i] {
                a.swapAt(i, j)
                return a
            }
            for j in 0..<i where a[j] != a[i] {
                let v = a.remove(at: j)
                a.append(v)
                return a
            }
            return []
        }
        return a
    }
}
