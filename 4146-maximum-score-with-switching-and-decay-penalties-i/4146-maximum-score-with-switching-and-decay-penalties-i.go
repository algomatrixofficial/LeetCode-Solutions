/*
Brute Force

func maxScore(events [][]int, transitionCost [][]int, decay []int) int64 {
    n := len(events)
    var goRec func(i, s, run int) int64
    goRec = func(i, s, run int) int64 {
        if i == n {
            return 0
        }
        best := int64(math.MinInt64)
        for c := 0; c < 3; c++ {
            var pen int64
            next := 1
            if c == s {
                pen = int64(decay[c]) * int64(run)
                next = run + 1
            } else {
                pen = int64(transitionCost[s][c])
            }
            best = max(best, int64(events[i][c])-pen+goRec(i+1, c, next))
        }
        return best
    }
    best := int64(math.MinInt64)
    for s := 0; s < 3; s++ {
        best = max(best, int64(events[0][s])+goRec(1, s, 1))
    }
    return best
}
*/

func maxScore(events [][]int, transitionCost [][]int, decay []int) int64 {
    n := len(events)
    best := make([][]int64, 3)
    for s := 0; s < 3; s++ {
        best[s] = make([]int64, n+2)
        best[s][1] = int64(events[0][s])
    }
    for i := 1; i < n; i++ {
        var mx [3]int64
        for p := 0; p < 3; p++ {
            mx[p] = math.MinInt64
            for k := 1; k <= i; k++ {
                mx[p] = max(mx[p], best[p][k])
            }
        }
        for s := 0; s < 3; s++ {
            for k := i; k >= 1; k-- {
                best[s][k+1] = best[s][k] - int64(decay[s])*int64(k) + int64(events[i][s])
            }
            sw := int64(math.MinInt64)
            for p := 0; p < 3; p++ {
                if p != s {
                    sw = max(sw, mx[p]-int64(transitionCost[p][s]))
                }
            }
            best[s][1] = sw + int64(events[i][s])
        }
    }
    ans := int64(math.MinInt64)
    for s := 0; s < 3; s++ {
        for k := 1; k <= n; k++ {
            ans = max(ans, best[s][k])
        }
    }
    return ans
}
