/*
Brute Force

class Solution {
    fun trap(height: IntArray): Int {
        val n = height.size
        var total = 0
        for (i in 0 until n) {
            var leftMax = 0
            var rightMax = 0
            for (j in 0..i) leftMax = maxOf(leftMax, height[j])
            for (j in i until n) rightMax = maxOf(rightMax, height[j])
            total += minOf(leftMax, rightMax) - height[i]
        }
        return total
    }
}
*/

/*
Better Approach

class Solution {
    fun trap(height: IntArray): Int {
        val n = height.size
        val prefixMax = IntArray(n)
        val suffixMax = IntArray(n)
        prefixMax[0] = height[0]
        for (i in 1 until n) prefixMax[i] = maxOf(prefixMax[i - 1], height[i])
        suffixMax[n - 1] = height[n - 1]
        for (i in n - 2 downTo 0) suffixMax[i] = maxOf(suffixMax[i + 1], height[i])
        var total = 0
        for (i in 0 until n) total += minOf(prefixMax[i], suffixMax[i]) - height[i]
        return total
    }
}
*/

class Solution {
    fun trap(height: IntArray): Int {
        var left = 0
        var right = height.size - 1
        var leftMax = 0
        var rightMax = 0
        var total = 0
        while (left < right) {
            if (height[left] <= height[right]) {
                if (leftMax > height[left]) total += leftMax - height[left]
                else leftMax = height[left]
                left++
            } else {
                if (rightMax > height[right]) total += rightMax - height[right]
                else rightMax = height[right]
                right--
            }
        }
        return total
    }
}