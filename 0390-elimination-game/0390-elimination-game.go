/*
Brute Force

func lastRemaining(n int) int {
    v := make([]int, n)
    for i := range v {
        v[i] = i + 1
    }
    left := true
    for len(v) > 1 {
        next := []int{}
        start := 1
        if !left && len(v)%2 == 0 {
            start = 0
        }
        for i := start; i < len(v); i += 2 {
            next = append(next, v[i])
        }
        v = next
        left = !left
    }
    return v[0]
}
*/

/*
Better Approach

func lastRemaining(n int) int {
    if n == 1 {
        return 1
    }
    return 2 * (n/2 + 1 - lastRemaining(n/2))
}
*/

func lastRemaining(n int) int {
    head, step, remaining, left := 1, 1, n, true
    for remaining > 1 {
        if left || remaining%2 == 1 {
            head += step
        }
        remaining /= 2
        step *= 2
        left = !left
    }
    return head
}
