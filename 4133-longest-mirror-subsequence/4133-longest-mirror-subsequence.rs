/*
Brute Force

impl Solution {
    pub fn longest_mirror_subsequence(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut best = 0;
        for mask in 1u64..(1u64 << n) {
            let seq: Vec<i32> = (0..n).filter(|&i| mask >> i & 1 == 1).map(|i| nums[i]).collect();
            let m = seq.len();
            let left: i32 = seq[..m / 2].iter().sum();
            let right: i32 = seq[m - m / 2..].iter().sum();
            if left == right {
                best = best.max(m as i32);
            }
        }
        best
    }
}
*/

/*
Better Approach

impl Solution {
    fn reach(nums: &Vec<i32>, from: usize, to: usize) -> Vec<Vec<bool>> {
        let mut dp = vec![vec![false; 1001]; 26];
        dp[0][500] = true;
        for i in from..to {
            let x = nums[i];
            for k in (1..26).rev() {
                for s in 0..=1000i32 {
                    if dp[k - 1][s as usize] && s + x >= 0 && s + x <= 1000 {
                        dp[k][(s + x) as usize] = true;
                    }
                }
            }
        }
        dp
    }

    pub fn longest_mirror_subsequence(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut best = 1;
        for b in 0..=n {
            let (left, right) = (Self::reach(&nums, 0, b), Self::reach(&nums, b, n));
            for k in 1..26 {
                if (0..=1000).any(|s| left[k][s] && right[k][s]) {
                    best = best.max(2 * k as i32);
                }
            }
        }
        for p in 0..n {
            let (left, right) = (Self::reach(&nums, 0, p), Self::reach(&nums, p + 1, n));
            for k in 1..26 {
                if (0..=1000).any(|s| left[k][s] && right[k][s]) {
                    best = best.max(2 * k as i32 + 1);
                }
            }
        }
        best
    }
}
*/

impl Solution {
    pub fn longest_mirror_subsequence(nums: Vec<i32>) -> i32 {
        let n = nums.len();
        let mut pre = vec![vec![vec![false; 1001]; 26]; n + 1];
        let mut suf = vec![vec![vec![false; 1001]; 26]; n + 1];
        pre[0][0][500] = true;
        suf[n][0][500] = true;
        for i in 0..n {
            let x = nums[i];
            for k in 0..26 {
                for s in 0..=1000i32 {
                    let p = s - x;
                    pre[i + 1][k][s as usize] = pre[i][k][s as usize] || (k > 0 && p >= 0 && p <= 1000 && pre[i][k - 1][p as usize]);
                }
            }
        }
        for i in (0..n).rev() {
            let x = nums[i];
            for k in 0..26 {
                for s in 0..=1000i32 {
                    let p = s - x;
                    suf[i][k][s as usize] = suf[i + 1][k][s as usize] || (k > 0 && p >= 0 && p <= 1000 && suf[i + 1][k - 1][p as usize]);
                }
            }
        }
        let mut best = 1;
        for b in 0..=n {
            for k in 1..26 {
                if (0..=1000).any(|s| pre[b][k][s] && suf[b][k][s]) {
                    best = best.max(2 * k as i32);
                }
            }
        }
        for p in 0..n {
            for k in 1..26 {
                if (0..=1000).any(|s| pre[p][k][s] && suf[p + 1][k][s]) {
                    best = best.max(2 * k as i32 + 1);
                }
            }
        }
        best
    }
}
