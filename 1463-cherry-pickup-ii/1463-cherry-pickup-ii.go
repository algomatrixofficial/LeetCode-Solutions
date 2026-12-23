/*
Brute Force

func cherryPickup(grid [][]int) int {
    m, n := len(grid), len(grid[0])
    var best func(r, c1, c2 int) int
    best = func(r, c1, c2 int) int {
        if c1 < 0 || c1 >= n || c2 < 0 || c2 >= n {
            return math.MinInt32
        }
        here := grid[r][c1]
        if c1 != c2 {
            here += grid[r][c2]
        }
        if r == m-1 {
            return here
        }
        next := math.MinInt32
        for d1 := -1; d1 <= 1; d1++ {
            for d2 := -1; d2 <= 1; d2++ {
                next = max(next, best(r+1, c1+d1, c2+d2))
            }
        }
        return here + next
    }
    return best(0, 0, n-1)
}
*/

/*
Better Approach

func cherryPickup(grid [][]int) int {
    m, n := len(grid), len(grid[0])
    memo := make([]int, m*n*n)
    for i := range memo {
        memo[i] = -1
    }
    var best func(r, c1, c2 int) int
    best = func(r, c1, c2 int) int {
        if c1 < 0 || c1 >= n || c2 < 0 || c2 >= n {
            return math.MinInt32
        }
        key := (r*n+c1)*n + c2
        if memo[key] != -1 {
            return memo[key]
        }
        res := grid[r][c1]
        if c1 != c2 {
            res += grid[r][c2]
        }
        if r < m-1 {
            next := math.MinInt32
            for d1 := -1; d1 <= 1; d1++ {
                for d2 := -1; d2 <= 1; d2++ {
                    next = max(next, best(r+1, c1+d1, c2+d2))
                }
            }
            res += next
        }
        memo[key] = res
        return res
    }
    return best(0, 0, n-1)
}
*/

func cherryPickup(grid [][]int) int {
    m, n := len(grid), len(grid[0])
    newTable := func() [][]int {
        t := make([][]int, n)
        for i := range t {
            t[i] = make([]int, n)
            for j := range t[i] {
                t[i][j] = math.MinInt32
            }
        }
        return t
    }
    dp := newTable()
    dp[0][n-1] = grid[0][0]
    if n > 1 {
        dp[0][n-1] += grid[0][n-1]
    }
    for r := 1; r < m; r++ {
        nxt := newTable()
        for c1 := 0; c1 < n; c1++ {
            for c2 := 0; c2 < n; c2++ {
                prev := math.MinInt32
                for p1 := c1 - 1; p1 <= c1+1; p1++ {
                    for p2 := c2 - 1; p2 <= c2+1; p2++ {
                        if p1 >= 0 && p1 < n && p2 >= 0 && p2 < n {
                            prev = max(prev, dp[p1][p2])
                        }
                    }
                }
                if prev == math.MinInt32 {
                    continue
                }
                gain := grid[r][c1]
                if c1 != c2 {
                    gain += grid[r][c2]
                }
                nxt[c1][c2] = prev + gain
            }
        }
        dp = nxt
    }
    ans := 0
    for _, row := range dp {
        for _, v := range row {
            ans = max(ans, v)
        }
    }
    return ans
}
