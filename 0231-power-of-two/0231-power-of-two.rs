/*
Brute Force

impl Solution {
    pub fn is_power_of_two(n: i32) -> bool {
        if n <= 0 {
            return false;
        }
        let mut x = n;
        while x % 2 == 0 {
            x /= 2;
        }
        x == 1
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn is_power_of_two(n: i32) -> bool {
        if n <= 0 {
            return false;
        }
        if n == 1 {
            return true;
        }
        n % 2 == 0 && Self::is_power_of_two(n / 2)
    }
}
*/

impl Solution {
    pub fn is_power_of_two(n: i32) -> bool {
        n > 0 && n & (n - 1) == 0
    }
}
