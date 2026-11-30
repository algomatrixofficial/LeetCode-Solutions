/*
Brute Force

func isPowerOfThree(n int) bool {
    if n <= 0 {
        return false
    }
    for n%3 == 0 {
        n /= 3
    }
    return n == 1
}
*/

/*
Better Approach

func isPowerOfThree(n int) bool {
    if n <= 0 {
        return false
    }
    if n == 1 {
        return true
    }
    return n%3 == 0 && isPowerOfThree(n/3)
}
*/

func isPowerOfThree(n int) bool {
    return n > 0 && 1162261467 % n == 0
}
