/*
Brute Force

impl Solution {
    pub fn is_power_of_three(n: i32) -> bool {
        if n <= 0 {
            return false;
        }
        let mut x = n;
        while x % 3 == 0 {
            x /= 3;
        }
        x == 1
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn is_power_of_three(n: i32) -> bool {
        if n <= 0 {
            return false;
        }
        if n == 1 {
            return true;
        }
        n % 3 == 0 && Self::is_power_of_three(n / 3)
    }
}
*/

impl Solution {
    pub fn is_power_of_three(n: i32) -> bool {
        n > 0 && 1162261467 % n == 0
    }
}
