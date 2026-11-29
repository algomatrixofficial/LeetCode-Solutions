/*
Brute Force

func getPermutation(n int, k int) string {
    s := make([]byte, n)
    for i := 0; i < n; i++ {
        s[i] = byte('1' + i)
    }
    for t := 1; t < k; t++ {
        i := n - 2
        for i >= 0 && s[i] >= s[i+1] {
            i--
        }
        j := n - 1
        for s[j] <= s[i] {
            j--
        }
        s[i], s[j] = s[j], s[i]
        for l, r := i+1, n-1; l < r; l, r = l+1, r-1 {
            s[l], s[r] = s[r], s[l]
        }
    }
    return string(s)
}
*/

/*
Better Approach

func getPermutation(n int, k int) string {
    count := 0
    used := make([]bool, n+1)
    cur := []byte{}
    var dfs func() bool
    dfs = func() bool {
        if len(cur) == n {
            count++
            return count == k
        }
        for d := 1; d <= n; d++ {
            if used[d] {
                continue
            }
            used[d] = true
            cur = append(cur, byte('0'+d))
            if dfs() {
                return true
            }
            cur = cur[:len(cur)-1]
            used[d] = false
        }
        return false
    }
    dfs()
    return string(cur)
}
*/

func getPermutation(n int, k int) string {
    fact := make([]int, n+1)
    fact[0] = 1
    for i := 1; i <= n; i++ {
        fact[i] = fact[i-1] * i
    }
    digits := []byte{}
    for i := 1; i <= n; i++ {
        digits = append(digits, byte('0'+i))
    }
    k--
    ans := []byte{}
    for i := n; i >= 1; i-- {
        idx := k / fact[i-1]
        k %= fact[i-1]
        ans = append(ans, digits[idx])
        digits = append(digits[:idx], digits[idx+1:]...)
    }
    return string(ans)
}
