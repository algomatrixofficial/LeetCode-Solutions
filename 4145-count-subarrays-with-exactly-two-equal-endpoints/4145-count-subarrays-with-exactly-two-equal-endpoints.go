/*
Brute Force

func countSubarrays(nums []int) int {
    n, count := len(nums), 0
    for i := 0; i < n; i++ {
        for j := i + 1; j < n; j++ {
            if nums[j] == nums[i] {
                count++
                break
            }
        }
    }
    return count
}
*/

func countSubarrays(nums []int) int {
    seen := map[int]bool{}
    count := 0
    for _, x := range nums {
        if seen[x] {
            count++
        } else {
            seen[x] = true
        }
    }
    return count
}
