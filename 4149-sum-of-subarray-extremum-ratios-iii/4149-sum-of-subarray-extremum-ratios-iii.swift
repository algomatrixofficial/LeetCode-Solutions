/*
Brute Force

class Solution {
    func extremumRatioSum(_ nums: [Int]) -> Int {
        let n = nums.count
        var total = 0
        for i in 0..<n {
            var mx = nums[i], mn = nums[i]
            for j in i..<n {
                mx = max(mx, nums[j])
                mn = min(mn, nums[j])
                total += mn / mx
            }
        }
        return total
    }
}
*/

class Solution {
    func extremumRatioSum(_ nums: [Int]) -> Int {
        var total = 0, run = 0
        for i in 0..<nums.count {
            run = (i > 0 && nums[i] == nums[i - 1]) ? run + 1 : 1
            total += run
        }
        return total
    }
}
