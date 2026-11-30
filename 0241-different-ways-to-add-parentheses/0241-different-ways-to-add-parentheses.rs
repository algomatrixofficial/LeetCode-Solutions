/*
Brute Force

impl Solution {
    pub fn diff_ways_to_compute(expression: String) -> Vec<i32> {
        let mut res = Vec::new();
        for (i, c) in expression.chars().enumerate() {
            if c == '+' || c == '-' || c == '*' {
                let left = Self::diff_ways_to_compute(expression[..i].to_string());
                let right = Self::diff_ways_to_compute(expression[i + 1..].to_string());
                for &a in &left {
                    for &b in &right {
                        res.push(match c {
                            '+' => a + b,
                            '-' => a - b,
                            _ => a * b,
                        });
                    }
                }
            }
        }
        if res.is_empty() {
            res.push(expression.parse().unwrap());
        }
        res
    }
}
*/

/*
Better Approach

use std::collections::HashMap;

impl Solution {
    pub fn diff_ways_to_compute(expression: String) -> Vec<i32> {
        fn solve(e: &str, memo: &mut HashMap<String, Vec<i32>>) -> Vec<i32> {
            if let Some(v) = memo.get(e) {
                return v.clone();
            }
            let mut res = Vec::new();
            for (i, c) in e.chars().enumerate() {
                if c == '+' || c == '-' || c == '*' {
                    let left = solve(&e[..i], memo);
                    let right = solve(&e[i + 1..], memo);
                    for &a in &left {
                        for &b in &right {
                            res.push(match c {
                                '+' => a + b,
                                '-' => a - b,
                                _ => a * b,
                            });
                        }
                    }
                }
            }
            if res.is_empty() {
                res.push(e.parse().unwrap());
            }
            memo.insert(e.to_string(), res.clone());
            res
        }
        solve(&expression, &mut HashMap::new())
    }
}
*/

impl Solution {
    pub fn diff_ways_to_compute(expression: String) -> Vec<i32> {
        let mut nums = Vec::new();
        let mut ops = Vec::new();
        let mut num = 0;
        for c in expression.bytes() {
            if c.is_ascii_digit() {
                num = num * 10 + (c - b'0') as i32;
            } else {
                nums.push(num);
                ops.push(c);
                num = 0;
            }
        }
        nums.push(num);
        let n = nums.len();
        let mut dp = vec![vec![Vec::<i32>::new(); n]; n];
        for i in 0..n {
            dp[i][i].push(nums[i]);
        }
        for len in 2..=n {
            for i in 0..=n - len {
                let j = i + len - 1;
                let mut cur = Vec::new();
                for k in i..j {
                    let op = ops[k];
                    for &a in &dp[i][k] {
                        for &b in &dp[k + 1][j] {
                            cur.push(match op {
                                b'+' => a + b,
                                b'-' => a - b,
                                _ => a * b,
                            });
                        }
                    }
                }
                dp[i][j] = cur;
            }
        }
        dp[0][n - 1].clone()
    }
}
