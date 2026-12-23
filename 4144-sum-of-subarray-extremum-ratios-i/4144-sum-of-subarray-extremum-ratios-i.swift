/*
Brute Force

class Solution {
    func extremumRatioSum(_ nums: [Int]) -> Double {
        let n = nums.count
        var total = 0.0
        for i in 0..<n {
            for j in i..<n {
                let sub = nums[i...j]
                total += Double(sub.max()!) / Double(sub.min()!)
            }
        }
        return total
    }
}
*/

class Solution {
    func extremumRatioSum(_ nums: [Int]) -> Double {
        let n = nums.count
        var total = 0.0
        for i in 0..<n {
            var mx = nums[i], mn = nums[i]
            for j in i..<n {
                mx = max(mx, nums[j])
                mn = min(mn, nums[j])
                total += Double(mx) / Double(mn)
            }
        }
        return total
    }
}
