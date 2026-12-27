/*
Brute Force

impl Solution {
    pub fn jump(nums: Vec<i32>) -> i32 {
        Self::go(&nums, 0)
    }
    fn go(nums: &Vec<i32>, i: usize) -> i32 {
        if i >= nums.len() - 1 { return 0; }
        let mut best = i32::MAX / 2;
        for s in 1..=nums[i] as usize {
            best = best.min(1 + Self::go(nums, i + s));
        }
        best
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn jump(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut dp = vec![i32::MAX / 2; n];
        dp[n - 1] = 0;
        for i in (0..n.saturating_sub(1)).rev() {
            let mut s = 1;
            while s <= nums[i] as usize && i + s < n {
                dp[i] = dp[i].min(1 + dp[i + s]);
                s += 1;
            }
        }
        dp[0]
    }
}
*/

impl Solution {
    pub fn jump(nums: Vec<i32>) -> i32 {
        let (mut jumps, mut end, mut far) = (0, 0usize, 0usize);
        for i in 0..nums.len().saturating_sub(1) {
            far = far.max(i + nums[i] as usize);
            if i == end {
                jumps += 1;
                end = far;
            }
        }
        jumps
    }
}
