/*
Brute Force

func isPowerOfFour(n int) bool {
    if n <= 0 {
        return false
    }
    for n%4 == 0 {
        n /= 4
    }
    return n == 1
}
*/

/*
Better Approach

func isPowerOfFour(n int) bool {
    if n <= 0 {
        return false
    }
    if n == 1 {
        return true
    }
    return n%4 == 0 && isPowerOfFour(n/4)
}
*/

func isPowerOfFour(n int) bool {
    return n > 0 && n&(n-1) == 0 && n&0x55555555 != 0
}
