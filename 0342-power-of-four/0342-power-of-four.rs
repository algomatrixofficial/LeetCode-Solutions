/*
Brute Force

impl Solution {
    pub fn is_power_of_four(n: i32) -> bool {
        if n <= 0 {
            return false;
        }
        let mut x = n;
        while x % 4 == 0 {
            x /= 4;
        }
        x == 1
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn is_power_of_four(n: i32) -> bool {
        if n <= 0 {
            return false;
        }
        if n == 1 {
            return true;
        }
        n % 4 == 0 && Self::is_power_of_four(n / 4)
    }
}
*/

impl Solution {
    pub fn is_power_of_four(n: i32) -> bool {
        n > 0 && (n & (n - 1)) == 0 && (n & 0x55555555) != 0
    }
}
