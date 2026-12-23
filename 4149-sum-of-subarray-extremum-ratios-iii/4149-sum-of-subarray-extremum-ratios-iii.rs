/*
Brute Force

impl Solution {
    pub fn extremum_ratio_sum(nums: Vec<i32>) -> i64 {
        let n = nums.len();
        let mut total = 0i64;
        for i in 0..n {
            let (mut mx, mut mn) = (nums[i], nums[i]);
            for j in i..n {
                mx = mx.max(nums[j]);
                mn = mn.min(nums[j]);
                total += (mn / mx) as i64;
            }
        }
        total
    }
}
*/

impl Solution {
    pub fn extremum_ratio_sum(nums: Vec<i32>) -> i64 {
        let (mut total, mut run) = (0i64, 0i64);
        for i in 0..nums.len() {
            run = if i > 0 && nums[i] == nums[i - 1] { run + 1 } else { 1 };
            total += run;
        }
        total
    }
}
