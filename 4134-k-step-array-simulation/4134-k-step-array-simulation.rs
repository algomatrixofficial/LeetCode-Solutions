/*
Brute Force

impl Solution {
    pub fn simulate_array(nums: Vec<i32>, k: i32) -> Vec<i32> {
        let mut a = nums.clone();
        let n = a.len();
        for _ in 0..k {
            let mut updated = a.clone();
            for i in 0..n {
                if i > 0 && a[i] > a[i - 1] {
                    updated[i] += 1;
                }
                if i + 1 < n && a[i] <= a[i + 1] {
                    updated[i] -= 1;
                }
            }
            a = updated;
        }
        a
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn simulate_array(nums: Vec<i32>, k: i32) -> Vec<i32> {
        let n = nums.len();
        let mut cur = nums.clone();
        let mut nxt = vec![0; n];
        for _ in 0..k {
            for i in 0..n {
                let mut d = 0;
                if i > 0 && cur[i] > cur[i - 1] {
                    d += 1;
                }
                if i + 1 < n && cur[i] <= cur[i + 1] {
                    d -= 1;
                }
                nxt[i] = cur[i] + d;
            }
            std::mem::swap(&mut cur, &mut nxt);
        }
        cur
    }
}
*/

impl Solution {
    pub fn simulate_array(nums: Vec<i32>, k: i32) -> Vec<i32> {
        let mut a = nums;
        let n = a.len();
        for _ in 0..k {
            let mut prev = a[0];
            for i in 0..n {
                let cur = a[i];
                let mut d = 0;
                if i > 0 && cur > prev {
                    d += 1;
                }
                if i + 1 < n && cur <= a[i + 1] {
                    d -= 1;
                }
                prev = cur;
                a[i] = cur + d;
            }
        }
        a
    }
}
