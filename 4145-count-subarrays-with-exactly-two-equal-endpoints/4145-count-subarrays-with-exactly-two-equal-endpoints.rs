/*
Brute Force

impl Solution {
    pub fn count_subarrays(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut count = 0;
        for i in 0..n {
            if nums[i + 1..].iter().any(|&x| x == nums[i]) { count += 1; }
        }
        count
    }
}
*/

use std::collections::HashSet;

impl Solution {
    pub fn count_subarrays(nums: Vec<i32>) -> i32 {
        let mut seen = HashSet::new();
        let mut count = 0;
        for x in nums {
            if !seen.insert(x) { count += 1; }
        }
        count
    }
}
