/*
Brute Force

impl Solution {
    pub fn min_falling_path_sum(matrix: Vec<Vec<i32>>) -> i32 {
        fn fall(a: &Vec<Vec<i32>>, i: usize, j: i32) -> i32 {
            let n = a.len() as i32;
            if j < 0 || j >= n {
                return i32::MAX;
            }
            let v = a[i][j as usize];
            if i == a.len() - 1 {
                return v;
            }
            v + fall(a, i + 1, j - 1).min(fall(a, i + 1, j)).min(fall(a, i + 1, j + 1))
        }
        (0..matrix.len() as i32).map(|j| fall(&matrix, 0, j)).min().unwrap()
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn min_falling_path_sum(matrix: Vec<Vec<i32>>) -> i32 {
        fn fall(a: &Vec<Vec<i32>>, i: usize, j: i32, memo: &mut Vec<Vec<Option<i32>>>) -> i32 {
            let n = a.len() as i32;
            if j < 0 || j >= n {
                return i32::MAX;
            }
            let v = a[i][j as usize];
            if i == a.len() - 1 {
                return v;
            }
            if let Some(c) = memo[i][j as usize] {
                return c;
            }
            let res = v + fall(a, i + 1, j - 1, memo).min(fall(a, i + 1, j, memo)).min(fall(a, i + 1, j + 1, memo));
            memo[i][j as usize] = Some(res);
            res
        }
        let n = matrix.len();
        let mut memo = vec![vec![None; n]; n];
        (0..n as i32).map(|j| fall(&matrix, 0, j, &mut memo)).min().unwrap()
    }
}
*/

impl Solution {
    pub fn min_falling_path_sum(matrix: Vec<Vec<i32>>) -> i32 {
        let n = matrix.len();
        let mut dp = matrix[0].clone();
        for i in 1..n {
            let mut cur = vec![0; n];
            for j in 0..n {
                let mut best = dp[j];
                if j > 0 {
                    best = best.min(dp[j - 1]);
                }
                if j + 1 < n {
                    best = best.min(dp[j + 1]);
                }
                cur[j] = matrix[i][j] + best;
            }
            dp = cur;
        }
        *dp.iter().min().unwrap()
    }
}
