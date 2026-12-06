/*
Brute Force

func rearrangeArray(nums []int, k int64) []int {
    n := len(nums)
    used := make([]bool, n)
    order := []int{}
    var build func(sum int64) bool
    build = func(sum int64) bool {
        if len(order) == n {
            return true
        }
        for i := 0; i < n; i++ {
            if used[i] || sum+int64(nums[i]) == k {
                continue
            }
            used[i] = true
            order = append(order, nums[i])
            if build(sum + int64(nums[i])) {
                return true
            }
            order = order[:len(order)-1]
            used[i] = false
        }
        return false
    }
    if build(0) {
        return order
    }
    return []int{}
}
*/

/*
Better Approach

func rearrangeArray(nums []int, k int64) []int {
    valid := func(a []int) bool {
        var sum int64
        for _, x := range a {
            sum += int64(x)
            if sum == k {
                return false
            }
        }
        return true
    }
    a := append([]int{}, nums...)
    sort.Ints(a)
    if valid(a) {
        return a
    }
    n := len(a)
    for i := 0; i < n; i++ {
        for j := i + 1; j < n; j++ {
            a[i], a[j] = a[j], a[i]
            if valid(a) {
                return a
            }
            a[i], a[j] = a[j], a[i]
        }
    }
    for j := 0; j < n; j++ {
        b := append(append(append([]int{}, a[:j]...), a[j+1:]...), a[j])
        if valid(b) {
            return b
        }
    }
    return []int{}
}
*/

func rearrangeArray(nums []int, k int64) []int {
    a := append([]int{}, nums...)
    sort.Ints(a)
    n := len(a)
    var sum int64
    for _, x := range a {
        sum += int64(x)
    }
    if sum == k {
        return []int{}
    }
    sum = 0
    for i := 0; i < n; i++ {
        sum += int64(a[i])
        if sum > k {
            break
        }
        if sum < k {
            continue
        }
        for j := i + 1; j < n; j++ {
            if a[j] != a[i] {
                a[i], a[j] = a[j], a[i]
                return a
            }
        }
        for j := 0; j < i; j++ {
            if a[j] != a[i] {
                v := a[j]
                copy(a[j:], a[j+1:])
                a[n-1] = v
                return a
            }
        }
        return []int{}
    }
    return a
}
