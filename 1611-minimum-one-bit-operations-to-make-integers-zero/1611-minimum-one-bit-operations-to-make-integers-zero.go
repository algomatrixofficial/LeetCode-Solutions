/*
Brute Force

func minimumOneBitOperations(n int) int {
    if n == 0 {
        return 0
    }
    limit := 1
    for limit <= n {
        limit <<= 1
    }
    dist := make([]int, limit)
    for i := range dist {
        dist[i] = -1
    }
    dist[0] = 0
    q := []int{0}
    for len(q) > 0 {
        x := q[0]
        q = q[1:]
        if x == n {
            return dist[x]
        }
        next := []int{x ^ 1}
        if low := x & -x; low != 0 && low<<1 < limit {
            next = append(next, x^(low<<1))
        }
        for _, y := range next {
            if dist[y] == -1 {
                dist[y] = dist[x] + 1
                q = append(q, y)
            }
        }
    }
    return dist[n]
}
*/

/*
Better Approach

func minimumOneBitOperations(n int) int {
    if n == 0 {
        return 0
    }
    b := 0
    for n>>(b+1) != 0 {
        b++
    }
    return (1<<(b+1) - 1) - minimumOneBitOperations(n^(1<<b))
}
*/

func minimumOneBitOperations(n int) int {
    ans := 0
    for n != 0 {
        ans ^= n
        n >>= 1
    }
    return ans
}
