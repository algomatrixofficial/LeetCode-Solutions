/*
Brute Force

func countSubarrays(nums []int) int64 {
    gcd := func(a, b int) int {
        for b != 0 {
            a, b = b, a%b
        }
        return a
    }
    n := len(nums)
    var count int64
    for i := 0; i < n; i++ {
        a, g := nums[i], nums[i]
        for j := i; j < n; j++ {
            a &= nums[j]
            g = gcd(g, nums[j])
            if a == g {
                count++
            }
        }
    }
    return count
}
*/

func countSubarrays(nums []int) int64 {
    gcd := func(a, b int) int {
        for b != 0 {
            a, b = b, a%b
        }
        return a
    }
    groups := [][4]int{}
    var count int64
    for j, x := range nums {
        next := make([][4]int, 0, len(groups)+1)
        for _, gr := range groups {
            a, g := gr[0]&x, gcd(gr[1], x)
            if m := len(next); m > 0 && next[m-1][0] == a && next[m-1][1] == g {
                next[m-1][3] = gr[3]
            } else {
                next = append(next, [4]int{a, g, gr[2], gr[3]})
            }
        }
        if m := len(next); m > 0 && next[m-1][0] == x && next[m-1][1] == x {
            next[m-1][3] = j
        } else {
            next = append(next, [4]int{x, x, j, j})
        }
        groups = next
        for _, gr := range groups {
            if gr[0] == gr[1] {
                count += int64(gr[3] - gr[2] + 1)
            }
        }
    }
    return count
}
