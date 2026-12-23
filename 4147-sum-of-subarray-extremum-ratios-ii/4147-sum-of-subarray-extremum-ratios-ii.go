/*
Brute Force

func extremumRatioSum(nums []int) float64 {
    n := len(nums)
    total := 0.0
    for i := 0; i < n; i++ {
        mx, mn := nums[i], nums[i]
        for j := i; j < n; j++ {
            mx = max(mx, nums[j])
            mn = min(mn, nums[j])
            total += float64(mx) / float64(mn)
        }
    }
    return total
}
*/

func extremumRatioSum(nums []int) float64 {
    a := nums
    var solve func(lo, hi int) float64
    solve = func(lo, hi int) float64 {
        if lo == hi {
            return 1
        }
        mid := (lo + hi) / 2
        res := solve(lo, mid) + solve(mid+1, hi)
        m := hi - mid
        rmx, rmn := make([]int, m), make([]int, m)
        pmx, pinv, prat := make([]float64, m+1), make([]float64, m+1), make([]float64, m+1)
        cx, cn := 0, math.MaxInt32
        for t := 0; t < m; t++ {
            cx = max(cx, a[mid+1+t])
            cn = min(cn, a[mid+1+t])
            rmx[t], rmn[t] = cx, cn
            pmx[t+1] = pmx[t] + float64(cx)
            pinv[t+1] = pinv[t] + 1/float64(cn)
            prat[t+1] = prat[t] + float64(cx)/float64(cn)
        }
        p1, p2, lx, ln := 0, 0, 0, math.MaxInt32
        for i := mid; i >= lo; i-- {
            lx = max(lx, a[i])
            ln = min(ln, a[i])
            for p1 < m && rmx[p1] <= lx {
                p1++
            }
            for p2 < m && rmn[p2] >= ln {
                p2++
            }
            x, y := min(p1, p2), max(p1, p2)
            res += float64(x) * float64(lx) / float64(ln)
            if p1 < p2 {
                res += (pmx[y] - pmx[x]) / float64(ln)
            } else {
                res += float64(lx) * (pinv[y] - pinv[x])
            }
            res += prat[m] - prat[y]
        }
        return res
    }
    return solve(0, len(a)-1)
}
