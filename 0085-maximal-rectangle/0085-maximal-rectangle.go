/*
Brute Force

func maximalRectangle(matrix [][]byte) int {
    m, n, best := len(matrix), len(matrix[0]), 0
    for r1 := 0; r1 < m; r1++ {
        for c1 := 0; c1 < n; c1++ {
            for r2 := r1; r2 < m; r2++ {
                for c2 := c1; c2 < n; c2++ {
                    ok := true
                    for r := r1; r <= r2 && ok; r++ {
                        for c := c1; c <= c2 && ok; c++ {
                            if matrix[r][c] == '0' {
                                ok = false
                            }
                        }
                    }
                    if ok {
                        best = max(best, (r2-r1+1)*(c2-c1+1))
                    }
                }
            }
        }
    }
    return best
}
*/

/*
Better Approach

func maximalRectangle(matrix [][]byte) int {
    m, n, best := len(matrix), len(matrix[0]), 0
    width := make([][]int, m)
    for r := range width {
        width[r] = make([]int, n)
        for c := 0; c < n; c++ {
            if matrix[r][c] == '1' {
                width[r][c] = 1
                if c > 0 {
                    width[r][c] += width[r][c-1]
                }
            }
        }
    }
    for r := 0; r < m; r++ {
        for c := 0; c < n; c++ {
            w := 1 << 30
            for k := r; k >= 0 && width[k][c] > 0; k-- {
                w = min(w, width[k][c])
                best = max(best, w*(r-k+1))
            }
        }
    }
    return best
}
*/

func maximalRectangle(matrix [][]byte) int {
    n, best := len(matrix[0]), 0
    h := make([]int, n+1)
    for _, row := range matrix {
        for c := 0; c < n; c++ {
            if row[c] == '1' {
                h[c]++
            } else {
                h[c] = 0
            }
        }
        st := []int{}
        for i := 0; i <= n; i++ {
            for len(st) > 0 && h[st[len(st)-1]] >= h[i] {
                height := h[st[len(st)-1]]
                st = st[:len(st)-1]
                left := -1
                if len(st) > 0 {
                    left = st[len(st)-1]
                }
                best = max(best, height*(i-left-1))
            }
            st = append(st, i)
        }
    }
    return best
}
