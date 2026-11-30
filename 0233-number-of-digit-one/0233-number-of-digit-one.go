/*
Brute Force

func countDigitOne(n int) int {
    count := 0
    for i := 1; i <= n; i++ {
        for x := i; x > 0; x /= 10 {
            if x%10 == 1 {
                count++
            }
        }
    }
    return count
}
*/

/*
Better Approach

func countDigitOne(n int) int {
    if n <= 0 {
        return 0
    }
    if n < 10 {
        return 1
    }
    p := 1
    for p*10 <= n {
        p *= 10
    }
    first, rest := n/p, n%p
    lead := p
    if first == 1 {
        lead = rest + 1
    }
    return lead + first*countDigitOne(p-1) + countDigitOne(rest)
}
*/

func countDigitOne(n int) int {
    count := 0
    for m := 1; m <= n; m *= 10 {
        a, b := n/m, n%m
        count += (a + 8) / 10 * m
        if a%10 == 1 {
            count += b + 1
        }
    }
    return count
}
