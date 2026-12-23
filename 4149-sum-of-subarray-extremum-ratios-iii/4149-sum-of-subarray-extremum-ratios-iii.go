/*
Brute Force

func extremumRatioSum(nums []int) int64 {
    n := len(nums)
    var total int64
    for i := 0; i < n; i++ {
        mx, mn := nums[i], nums[i]
        for j := i; j < n; j++ {
            mx = max(mx, nums[j])
            mn = min(mn, nums[j])
            total += int64(mn / mx)
        }
    }
    return total
}
*/

func extremumRatioSum(nums []int) int64 {
    var total, run int64
    for i := range nums {
        if i > 0 && nums[i] == nums[i-1] {
            run++
        } else {
            run = 1
        }
        total += run
    }
    return total
}
