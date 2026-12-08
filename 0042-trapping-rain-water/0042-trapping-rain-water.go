/*
Brute Force

func trap(height []int) int {
    n, total := len(height), 0
    for i := 0; i < n; i++ {
        leftMax, rightMax := 0, 0
        for j := 0; j <= i; j++ {
            leftMax = max(leftMax, height[j])
        }
        for j := i; j < n; j++ {
            rightMax = max(rightMax, height[j])
        }
        total += min(leftMax, rightMax) - height[i]
    }
    return total
}
*/

/*
Better Approach

func trap(height []int) int {
    n := len(height)
    prefixMax := make([]int, n)
    suffixMax := make([]int, n)
    prefixMax[0] = height[0]
    for i := 1; i < n; i++ {
        prefixMax[i] = max(prefixMax[i-1], height[i])
    }
    suffixMax[n-1] = height[n-1]
    for i := n - 2; i >= 0; i-- {
        suffixMax[i] = max(suffixMax[i+1], height[i])
    }
    total := 0
    for i := 0; i < n; i++ {
        total += min(prefixMax[i], suffixMax[i]) - height[i]
    }
    return total
}
*/

func trap(height []int) int {
    left, right := 0, len(height)-1
    leftMax, rightMax, total := 0, 0, 0
    for left < right {
        if height[left] <= height[right] {
            if leftMax > height[left] {
                total += leftMax - height[left]
            } else {
                leftMax = height[left]
            }
            left++
        } else {
            if rightMax > height[right] {
                total += rightMax - height[right]
            } else {
                rightMax = height[right]
            }
            right--
        }
    }
    return total
}