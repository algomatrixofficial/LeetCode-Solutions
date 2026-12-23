/*
Brute Force

class Solution {
    func countSubarrays(_ nums: [Int]) -> Int {
        let n = nums.count
        var count = 0
        for i in 0..<n {
            var j = i + 1
            while j < n {
                if nums[j] == nums[i] {
                    count += 1
                    break
                }
                j += 1
            }
        }
        return count
    }
}
*/

class Solution {
    func countSubarrays(_ nums: [Int]) -> Int {
        var seen = Set<Int>()
        var count = 0
        for x in nums {
            if seen.contains(x) { count += 1 } else { seen.insert(x) }
        }
        return count
    }
}
