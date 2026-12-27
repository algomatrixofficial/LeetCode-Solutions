/*
Brute Force

func countSubarrays(nums []int, queries [][]int) []int64 {
    gcd := func(a, b int) int {
        for b != 0 {
            a, b = b, a%b
        }
        return a
    }
    ans := make([]int64, len(queries))
    for k, q := range queries {
        for i := q[0]; i <= q[1]; i++ {
            a, g := nums[i], nums[i]
            for j := i; j <= q[1]; j++ {
                a &= nums[j]
                g = gcd(g, nums[j])
                if a == g {
                    ans[k]++
                }
            }
        }
    }
    return ans
}
*/

func countSubarrays(nums []int, queries [][]int) []int64 {
    gcd := func(a, b int) int {
        for b != 0 {
            a, b = b, a%b
        }
        return a
    }
    n := len(nums)
    b1, b2 := make([]int64, n+2), make([]int64, n+2)
    add := func(b []int64, i int, v int64) {
        for i++; i <= n+1; i += i & -i {
            b[i] += v
        }
    }
    pre := func(b []int64, i int) int64 {
        var s int64
        for i++; i > 0; i -= i & -i {
            s += b[i]
        }
        return s
    }
    prefixSum := func(i int) int64 {
        if i < 0 {
            return 0
        }
        return pre(b1, i)*int64(i+1) - pre(b2, i)
    }
    byRight := make([][]int, n)
    for k, q := range queries {
        byRight[q[1]] = append(byRight[q[1]], k)
    }
    ans := make([]int64, len(queries))
    groups := [][4]int{}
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
                add(b1, gr[2], 1)
                add(b1, gr[3]+1, -1)
                add(b2, gr[2], int64(gr[2]))
                add(b2, gr[3]+1, -int64(gr[3]+1))
            }
        }
        for _, k := range byRight[j] {
            ans[k] = prefixSum(j) - prefixSum(queries[k][0]-1)
        }
    }
    return ans
}
