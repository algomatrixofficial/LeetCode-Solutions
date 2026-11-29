/*
Brute Force

func myPow(x float64, n int) float64 {
    if n < 0 {
        x = 1 / x
        n = -n
    }
    ans := 1.0
    for i := 0; i < n; i++ {
        ans *= x
    }
    return ans
}
*/

/*
Better Approach

func myPow(x float64, n int) float64 {
    if n < 0 {
        return 1 / myPow(x, -n)
    }
    if n == 0 {
        return 1
    }
    half := myPow(x, n/2)
    if n%2 == 1 {
        return half * half * x
    }
    return half * half
}
*/

func myPow(x float64, n int) float64 {
    neg := n < 0
    if neg {
        n = -n
    }
    ans := 1.0
    for n > 0 {
        if n&1 == 1 {
            ans *= x
        }
        x *= x
        n >>= 1
    }
    if neg {
        return 1 / ans
    }
    return ans
}
