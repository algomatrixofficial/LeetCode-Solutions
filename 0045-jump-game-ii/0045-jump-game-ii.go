/*
Brute Force

func jump(nums []int) int {
    n := len(nums)
    var g func(int) int
    g = func(i int) int {
        if i >= n-1 {
            return 0
        }
        best := 1 << 30
        for s := 1; s <= nums[i]; s++ {
            best = min(best, 1+g(i+s))
        }
        return best
    }
    return g(0)
}
*/

/*
Better Approach

func jump(nums []int) int {
    n := len(nums)
    dp := make([]int, n)
    for i := range dp {
        dp[i] = 1 << 30
    }
    dp[n-1] = 0
    for i := n - 2; i >= 0; i-- {
        for s := 1; s <= nums[i] && i+s < n; s++ {
            dp[i] = min(dp[i], 1+dp[i+s])
        }
    }
    return dp[0]
}
*/

func jump(nums []int) int {
    jumps, end, far := 0, 0, 0
    for i := 0; i+1 < len(nums); i++ {
        far = max(far, i+nums[i])
        if i == end {
            jumps++
            end = far
        }
    }
    return jumps
}
