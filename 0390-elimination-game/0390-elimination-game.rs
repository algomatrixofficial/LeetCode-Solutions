/*
Brute Force

impl Solution {
    pub fn last_remaining(n: i32) -> i32 {
        let mut v: Vec<i32> = (1..=n).collect();
        let mut left = true;
        while v.len() > 1 {
            let start = if left || v.len() % 2 == 1 { 1 } else { 0 };
            v = v.iter().skip(start).step_by(2).cloned().collect();
            left = !left;
        }
        v[0]
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn last_remaining(n: i32) -> i32 {
        if n == 1 {
            return 1;
        }
        2 * (n / 2 + 1 - Self::last_remaining(n / 2))
    }
}
*/

impl Solution {
    pub fn last_remaining(n: i32) -> i32 {
        let (mut head, mut step, mut remaining, mut left) = (1, 1, n, true);
        while remaining > 1 {
            if left || remaining % 2 == 1 {
                head += step;
            }
            remaining /= 2;
            step *= 2;
            left = !left;
        }
        head
    }
}
