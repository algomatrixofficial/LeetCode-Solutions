/*
Brute Force

impl Solution {
    pub fn extremum_ratio_sum(nums: Vec<i32>) -> f64 {
        let n = nums.len();
        let mut total = 0.0;
        for i in 0..n {
            for j in i..n {
                let mx = *nums[i..=j].iter().max().unwrap();
                let mn = *nums[i..=j].iter().min().unwrap();
                total += mx as f64 / mn as f64;
            }
        }
        total
    }
}
*/

impl Solution {
    pub fn extremum_ratio_sum(nums: Vec<i32>) -> f64 {
        let n = nums.len();
        let mut total = 0.0;
        for i in 0..n {
            let (mut mx, mut mn) = (nums[i], nums[i]);
            for j in i..n {
                mx = mx.max(nums[j]);
                mn = mn.min(nums[j]);
                total += mx as f64 / mn as f64;
            }
        }
        total
    }
}
