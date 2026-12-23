/*
Brute Force

func extremumRatioSum(nums []int) int64 {
    n := len(nums)
    var total int64
    for i := 0; i < n; i++ {
        mx, mn := nums[i], nums[i]
        for j := i; j < n; j++ {
            mx = max(mx, nums[j])
            mn = min(mn, nums[j])
            total += int64(mx / mn)
        }
    }
    return total
}
*/

func extremumRatioSum(a []int) int64 {
    n := len(a)
    sp := [][]int{append([]int(nil), a...)}
    for j := 1; 1<<j <= n; j++ {
        prev, h := sp[j-1], 1<<(j-1)
        cur := make([]int, n-(1<<j)+1)
        for i := range cur {
            cur[i] = max(prev[i], prev[i+h])
        }
        sp = append(sp, cur)
    }
    lg := make([]int, n+1)
    for i := 2; i <= n; i++ {
        lg[i] = lg[i/2] + 1
    }
    rmax := func(l, r int) int {
        k := lg[r-l+1]
        return max(sp[k][l], sp[k][r-(1<<k)+1])
    }
    pl, nr, st := make([]int, n), make([]int, n), []int{}
    for i := 0; i < n; i++ {
        nr[i] = n
        for len(st) > 0 && a[st[len(st)-1]] > a[i] {
            nr[st[len(st)-1]] = i
            st = st[:len(st)-1]
        }
        pl[i] = -1
        if len(st) > 0 {
            pl[i] = st[len(st)-1]
        }
        st = append(st, i)
    }
    total := 0
    for i := 0; i < n; i++ {
        v, L, R := a[i], pl[i], nr[i]
        tot := (i - L) * (R - i)
        total += tot
        lmax, rmx := 0, 0
        if i-1 > L {
            lmax = rmax(L+1, i-1)
        }
        if R-1 > i {
            rmx = rmax(i+1, R-1)
        }
        top := max(lmax, rmx)
        p, q := i-1, i+1
        for x := 2 * v; x <= top; x += v {
            lp, rq := L, R
            if x <= lmax {
                b := 0
                for p-(1<<b)+1 > L && sp[b][p-(1<<b)+1] < x {
                    p -= 1 << b
                    b++
                }
                for b > 0 {
                    b--
                    s := p - (1 << b) + 1
                    if s > L && sp[b][s] < x {
                        p = s - 1
                    }
                }
                lp = p
            }
            if x <= rmx {
                b := 0
                for q+(1<<b)-1 < R && sp[b][q] < x {
                    q += 1 << b
                    b++
                }
                for b > 0 {
                    b--
                    if q+(1<<b)-1 < R && sp[b][q] < x {
                        q += 1 << b
                    }
                }
                rq = q
            }
            total += tot - (i-lp)*(rq-i)
        }
    }
    return int64(total)
}
