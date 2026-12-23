/*
Brute Force

func findKthBit(n int, k int) byte {
    s := []byte{'0'}
    for i := 2; i <= n; i++ {
        inv := make([]byte, len(s))
        for j := range s {
            if s[len(s)-1-j] == '0' {
                inv[j] = '1'
            } else {
                inv[j] = '0'
            }
        }
        s = append(append(s, '1'), inv...)
    }
    return s[k-1]
}
*/

/*
Better Approach

func findKthBit(n int, k int) byte {
    if n == 1 {
        return '0'
    }
    mid := 1 << (n - 1)
    if k == mid {
        return '1'
    }
    if k < mid {
        return findKthBit(n-1, k)
    }
    if findKthBit(n-1, 2*mid-k) == '0' {
        return '1'
    }
    return '0'
}
*/

func findKthBit(n int, k int) byte {
    if k&1 == 1 {
        return byte('0' + (k>>1)&1)
    }
    odd := k / (k & -k)
    return byte('0' + 1 - (odd>>1)&1)
}
