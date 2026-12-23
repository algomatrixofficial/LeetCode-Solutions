/*
Brute Force

impl Solution {
    fn go(nums: &Vec<i32>, i: usize, prev: i32) -> i64 {
        if i == nums.len() { return 1; }
        let mut total = 0i64;
        for v in 1..=nums[i] {
            if i == 0 || (v - prev).abs() <= 1 {
                total = (total + Self::go(nums, i + 1, v)) % 1_000_000_007;
            }
        }
        total
    }

    pub fn count_good_arrays(nums: Vec<i32>) -> i32 {
        Self::go(&nums, 0, 0) as i32
    }
}
*/

impl Solution {
    pub fn count_good_arrays(nums: Vec<i32>) -> i32 {
        const MOD: i64 = 1_000_000_007;
        let mut dp = vec![0i64; 102];
        for v in 1..=nums[0] as usize { dp[v] = 1; }
        for &x in &nums[1..] {
            let mut nd = vec![0i64; 102];
            for v in 1..=x as usize { nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD; }
            dp = nd;
        }
        (dp.iter().sum::<i64>() % MOD) as i32
    }
}
