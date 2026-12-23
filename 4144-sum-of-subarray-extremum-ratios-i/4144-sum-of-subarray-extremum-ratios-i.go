/*
Brute Force

func extremumRatioSum(nums []int) float64 {
    n := len(nums)
    total := 0.0
    for i := 0; i < n; i++ {
        for j := i; j < n; j++ {
            mx, mn := nums[i], nums[i]
            for k := i; k <= j; k++ {
                mx = max(mx, nums[k])
                mn = min(mn, nums[k])
            }
            total += float64(mx) / float64(mn)
        }
    }
    return total
}
*/

func extremumRatioSum(nums []int) float64 {
    n := len(nums)
    total := 0.0
    for i := 0; i < n; i++ {
        mx, mn := nums[i], nums[i]
        for j := i; j < n; j++ {
            mx = max(mx, nums[j])
            mn = min(mn, nums[j])
            total += float64(mx) / float64(mn)
        }
    }
    return total
}
