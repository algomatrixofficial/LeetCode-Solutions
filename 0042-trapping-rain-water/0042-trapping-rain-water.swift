/*
Brute Force

class Solution {
    func trap(_ height: [Int]) -> Int {
        let n = height.count
        var total = 0
        for i in 0..<n {
            var leftMax = 0, rightMax = 0
            for j in 0...i { leftMax = max(leftMax, height[j]) }
            for j in i..<n { rightMax = max(rightMax, height[j]) }
            total += min(leftMax, rightMax) - height[i]
        }
        return total
    }
}
*/

/*
Better Approach

class Solution {
    func trap(_ height: [Int]) -> Int {
        let n = height.count
        var prefixMax = [Int](repeating: 0, count: n)
        var suffixMax = [Int](repeating: 0, count: n)
        prefixMax[0] = height[0]
        for i in 1..<n { prefixMax[i] = max(prefixMax[i - 1], height[i]) }
        suffixMax[n - 1] = height[n - 1]
        for i in stride(from: n - 2, through: 0, by: -1) { suffixMax[i] = max(suffixMax[i + 1], height[i]) }
        var total = 0
        for i in 0..<n { total += min(prefixMax[i], suffixMax[i]) - height[i] }
        return total
    }
}
*/

class Solution {
    func trap(_ height: [Int]) -> Int {
        var left = 0, right = height.count - 1
        var leftMax = 0, rightMax = 0, total = 0
        while left < right {
            if height[left] <= height[right] {
                if leftMax > height[left] { total += leftMax - height[left] }
                else { leftMax = height[left] }
                left += 1
            } else {
                if rightMax > height[right] { total += rightMax - height[right] }
                else { rightMax = height[right] }
                right -= 1
            }
        }
        return total
    }
}