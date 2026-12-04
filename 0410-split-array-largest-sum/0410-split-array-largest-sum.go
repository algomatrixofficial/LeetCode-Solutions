/*
Brute Force

func splitArray(nums []int, k int) int {
    n := len(nums)
    var solve func(i, k int) int
    solve = func(i, k int) int {
        if k == 1 {
            s := 0
            for j := i; j < n; j++ {
                s += nums[j]
            }
            return s
        }
        best, sum := math.MaxInt32, 0
        for j := i; j <= n-k; j++ {
            sum += nums[j]
            best = min(best, max(sum, solve(j+1, k-1)))
        }
        return best
    }
    return solve(0, k)
}
*/

/*
Better Approach

func splitArray(nums []int, k int) int {
    n := len(nums)
    pre := make([]int, n+1)
    for i, x := range nums {
        pre[i+1] = pre[i] + x
    }
    dp := make([][]int, k+1)
    for p := range dp {
        dp[p] = make([]int, n+1)
        for i := range dp[p] {
            dp[p][i] = math.MaxInt64
        }
    }
    dp[0][0] = 0
    for p := 1; p <= k; p++ {
        for i := 1; i <= n; i++ {
            for j := p - 1; j < i; j++ {
                if dp[p-1][j] != math.MaxInt64 {
                    dp[p][i] = min(dp[p][i], max(dp[p-1][j], pre[i]-pre[j]))
                }
            }
        }
    }
    return dp[k][n]
}
*/

func splitArray(nums []int, k int) int {
    lo, hi := 0, 0
    for _, x := range nums {
        lo = max(lo, x)
        hi += x
    }
    canSplit := func(limit int) bool {
        parts, sum := 1, 0
        for _, x := range nums {
            if sum+x > limit {
                parts++
                sum = 0
            }
            sum += x
        }
        return parts <= k
    }
    for lo < hi {
        mid := (lo + hi) / 2
        if canSplit(mid) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    return lo
}
