/*
Brute Force

func minOperations(nums []int) int {
    a := append([]int{}, nums...)
    n, ops := len(a), 0
    for {
        i := 0
        for i < n/2 && a[i] == a[n-1-i] {
            i++
        }
        if i == n/2 {
            return ops
        }
        x, y := a[i], a[n-1-i]
        for j := range a {
            if a[j] == x {
                a[j] = y
            }
        }
        ops++
    }
}
*/

/*
Better Approach

func minOperations(nums []int) int {
    n := len(nums)
    adj := map[int][]int{}
    for i := 0; i < n/2; i++ {
        x, y := nums[i], nums[n-1-i]
        if x == y {
            continue
        }
        adj[x] = append(adj[x], y)
        adj[y] = append(adj[y], x)
    }
    seen := map[int]bool{}
    ops := 0
    for start := range adj {
        if seen[start] {
            continue
        }
        seen[start] = true
        stack := []int{start}
        size := 0
        for len(stack) > 0 {
            v := stack[len(stack)-1]
            stack = stack[:len(stack)-1]
            size++
            for _, w := range adj[v] {
                if !seen[w] {
                    seen[w] = true
                    stack = append(stack, w)
                }
            }
        }
        ops += size - 1
    }
    return ops
}
*/

func minOperations(nums []int) int {
    parent := map[int]int{}
    find := func(x int) int {
        if _, ok := parent[x]; !ok {
            parent[x] = x
        }
        for parent[x] != x {
            parent[x] = parent[parent[x]]
            x = parent[x]
        }
        return x
    }
    n, ops := len(nums), 0
    for i := 0; i < n/2; i++ {
        a, b := find(nums[i]), find(nums[n-1-i])
        if a != b {
            parent[a] = b
            ops++
        }
    }
    return ops
}
