/*
Brute Force

func longestMirrorSubsequence(nums []int) int {
    n, best := len(nums), 0
    for mask := int64(1); mask < int64(1)<<n; mask++ {
        seq := []int{}
        for i := 0; i < n; i++ {
            if mask>>i&1 == 1 {
                seq = append(seq, nums[i])
            }
        }
        m := len(seq)
        left, right := 0, 0
        for i := 0; i < m/2; i++ {
            left += seq[i]
            right += seq[m-1-i]
        }
        if left == right && m > best {
            best = m
        }
    }
    return best
}
*/

/*
Better Approach

func longestMirrorSubsequence(nums []int) int {
    reach := func(from, to int) [26][1001]bool {
        var dp [26][1001]bool
        dp[0][500] = true
        for i := from; i < to; i++ {
            x := nums[i]
            for k := 25; k >= 1; k-- {
                for s := 0; s <= 1000; s++ {
                    if dp[k-1][s] && s+x >= 0 && s+x <= 1000 {
                        dp[k][s+x] = true
                    }
                }
            }
        }
        return dp
    }
    n, best := len(nums), 1
    for b := 0; b <= n; b++ {
        left, right := reach(0, b), reach(b, n)
        for k := 1; k < 26; k++ {
            for s := 0; s <= 1000; s++ {
                if left[k][s] && right[k][s] && 2*k > best {
                    best = 2 * k
                }
            }
        }
    }
    for p := 0; p < n; p++ {
        left, right := reach(0, p), reach(p+1, n)
        for k := 1; k < 26; k++ {
            for s := 0; s <= 1000; s++ {
                if left[k][s] && right[k][s] && 2*k+1 > best {
                    best = 2*k + 1
                }
            }
        }
    }
    return best
}
*/

func longestMirrorSubsequence(nums []int) int {
    n := len(nums)
    pre := make([][26][1001]bool, n+1)
    suf := make([][26][1001]bool, n+1)
    pre[0][0][500] = true
    suf[n][0][500] = true
    for i := 0; i < n; i++ {
        x := nums[i]
        for k := 0; k < 26; k++ {
            for s := 0; s <= 1000; s++ {
                pre[i+1][k][s] = pre[i][k][s] || (k > 0 && s-x >= 0 && s-x <= 1000 && pre[i][k-1][s-x])
            }
        }
    }
    for i := n - 1; i >= 0; i-- {
        x := nums[i]
        for k := 0; k < 26; k++ {
            for s := 0; s <= 1000; s++ {
                suf[i][k][s] = suf[i+1][k][s] || (k > 0 && s-x >= 0 && s-x <= 1000 && suf[i+1][k-1][s-x])
            }
        }
    }
    best := 1
    for b := 0; b <= n; b++ {
        for k := 1; k < 26; k++ {
            for s := 0; s <= 1000; s++ {
                if pre[b][k][s] && suf[b][k][s] && 2*k > best {
                    best = 2 * k
                }
            }
        }
    }
    for p := 0; p < n; p++ {
        for k := 1; k < 26; k++ {
            for s := 0; s <= 1000; s++ {
                if pre[p][k][s] && suf[p+1][k][s] && 2*k+1 > best {
                    best = 2*k + 1
                }
            }
        }
    }
    return best
}
