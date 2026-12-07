/*
Brute Force

func minStepsToTarget(grid [][]int, target []int) int {
    m, n := len(grid), len(grid[0])
    dr, dc := []int{-1, 0, 1, 0}, []int{0, 1, 0, -1}
    bfs := func(sr, sc int) int {
        dist := make([]int, m*n)
        for i := range dist {
            dist[i] = -1
        }
        dist[sr*n+sc] = 1
        q := []int{sr*n + sc}
        for h := 0; h < len(q); h++ {
            cur := q[h]
            r, c := cur/n, cur%n
            if r == target[0] && c == target[1] {
                return dist[cur]
            }
            for d := 0; d < 4; d++ {
                if grid[r][c]>>d&1 == 0 {
                    continue
                }
                nr, nc := r+dr[d], c+dc[d]
                if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr*n+nc] != -1 {
                    continue
                }
                dist[nr*n+nc] = dist[cur] + 1
                q = append(q, nr*n+nc)
            }
        }
        return -1
    }
    best := -1
    for r := 0; r < m; r++ {
        for c := 0; c < n; c++ {
            g := grid[r][c]
            if (r == 0 && g&1 != 0) || (c == n-1 && g&2 != 0) || (r == m-1 && g&4 != 0) || (c == 0 && g&8 != 0) {
                if d := bfs(r, c); d != -1 && (best == -1 || d < best) {
                    best = d
                }
            }
        }
    }
    return best
}
*/

/*
Better Approach

func minStepsToTarget(grid [][]int, target []int) int {
    m, n := len(grid), len(grid[0])
    dr, dc := []int{-1, 0, 1, 0}, []int{0, 1, 0, -1}
    dist := make([]int, m*n)
    for i := range dist {
        dist[i] = -1
    }
    start := target[0]*n + target[1]
    dist[start] = 0
    q := []int{start}
    for h := 0; h < len(q); h++ {
        cur := q[h]
        r, c := cur/n, cur%n
        for d := 0; d < 4; d++ {
            if grid[r][c]>>d&1 == 0 {
                continue
            }
            nr, nc := r+dr[d], c+dc[d]
            if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr*n+nc] != -1 {
                continue
            }
            dist[nr*n+nc] = dist[cur] + 1
            q = append(q, nr*n+nc)
        }
    }
    best := -1
    for r := 0; r < m; r++ {
        for c := 0; c < n; c++ {
            g, d := grid[r][c], dist[r*n+c]
            entrance := (r == 0 && g&1 != 0) || (c == n-1 && g&2 != 0) || (r == m-1 && g&4 != 0) || (c == 0 && g&8 != 0)
            if entrance && d != -1 && (best == -1 || d+1 < best) {
                best = d + 1
            }
        }
    }
    return best
}
*/

func minStepsToTarget(grid [][]int, target []int) int {
    m, n := len(grid), len(grid[0])
    dr, dc := []int{-1, 0, 1, 0}, []int{0, 1, 0, -1}
    dist := make([]int, m*n)
    for i := range dist {
        dist[i] = -1
    }
    q := make([]int, 0, m*n)
    for r := 0; r < m; r++ {
        for c := 0; c < n; c++ {
            g := grid[r][c]
            if (r == 0 && g&1 != 0) || (c == n-1 && g&2 != 0) || (r == m-1 && g&4 != 0) || (c == 0 && g&8 != 0) {
                dist[r*n+c] = 1
                q = append(q, r*n+c)
            }
        }
    }
    goal := target[0]*n + target[1]
    for h := 0; h < len(q); h++ {
        cur := q[h]
        if cur == goal {
            return dist[cur]
        }
        r, c := cur/n, cur%n
        for d := 0; d < 4; d++ {
            if grid[r][c]>>d&1 == 0 {
                continue
            }
            nr, nc := r+dr[d], c+dc[d]
            if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr*n+nc] != -1 {
                continue
            }
            dist[nr*n+nc] = dist[cur] + 1
            q = append(q, nr*n+nc)
        }
    }
    return -1
}
