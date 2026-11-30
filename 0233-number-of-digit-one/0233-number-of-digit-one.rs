/*
Brute Force

impl Solution {
    pub fn count_digit_one(n: i32) -> i32 {
        let mut count = 0;
        for i in 1..=n {
            let mut x = i;
            while x > 0 {
                if x % 10 == 1 {
                    count += 1;
                }
                x /= 10;
            }
        }
        count
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn count_digit_one(n: i32) -> i32 {
        fn f(n: i64) -> i64 {
            if n <= 0 {
                return 0;
            }
            if n < 10 {
                return 1;
            }
            let mut p = 1i64;
            while p * 10 <= n {
                p *= 10;
            }
            let (first, rest) = (n / p, n % p);
            let lead = if first == 1 { rest + 1 } else { p };
            lead + first * f(p - 1) + f(rest)
        }
        f(n as i64) as i32
    }
}
*/

impl Solution {
    pub fn count_digit_one(n: i32) -> i32 {
        let n = n as i64;
        let mut count = 0i64;
        let mut m = 1i64;
        while m <= n {
            let (a, b) = (n / m, n % m);
            count += (a + 8) / 10 * m + if a % 10 == 1 { b + 1 } else { 0 };
            m *= 10;
        }
        count as i32
    }
}
