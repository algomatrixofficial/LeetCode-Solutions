/*
Brute Force

func simulateArray(nums []int, k int) []int {
    a := append([]int{}, nums...)
    n := len(a)
    for step := 0; step < k; step++ {
        updated := append([]int{}, a...)
        for i := 0; i < n; i++ {
            if i > 0 && a[i] > a[i-1] {
                updated[i]++
            }
            if i < n-1 && a[i] <= a[i+1] {
                updated[i]--
            }
        }
        a = updated
    }
    return a
}
*/

/*
Better Approach

func simulateArray(nums []int, k int) []int {
    n := len(nums)
    cur, nxt := append([]int{}, nums...), make([]int, n)
    for ; k > 0; k-- {
        for i := 0; i < n; i++ {
            d := 0
            if i > 0 && cur[i] > cur[i-1] {
                d++
            }
            if i < n-1 && cur[i] <= cur[i+1] {
                d--
            }
            nxt[i] = cur[i] + d
        }
        cur, nxt = nxt, cur
    }
    return cur
}
*/

func simulateArray(nums []int, k int) []int {
    n := len(nums)
    for ; k > 0; k-- {
        prev := nums[0]
        for i := 0; i < n; i++ {
            cur, d := nums[i], 0
            if i > 0 && cur > prev {
                d++
            }
            if i < n-1 && cur <= nums[i+1] {
                d--
            }
            prev = cur
            nums[i] = cur + d
        }
    }
    return nums
}
