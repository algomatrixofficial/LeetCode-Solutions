/*
Brute Force

impl Solution {
    pub fn maximal_square(matrix: Vec<Vec<char>>) -> i32 {
        let (m, n) = (matrix.len(), matrix[0].len());
        let all_ones = |i: usize, j: usize, k: usize| -> bool {
            (0..=k).all(|t| matrix[i + k][j + t] == '1' && matrix[i + t][j + k] == '1')
        };
        let mut best = 0;
        for i in 0..m {
            for j in 0..n {
                let mut k = 0;
                while i + k < m && j + k < n && all_ones(i, j, k) {
                    k += 1;
                }
                best = best.max(k);
            }
        }
        (best * best) as i32
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn maximal_square(matrix: Vec<Vec<char>>) -> i32 {
        let (m, n) = (matrix.len(), matrix[0].len());
        let mut dp = vec![vec![0; n + 1]; m + 1];
        let mut best = 0;
        for i in 1..=m {
            for j in 1..=n {
                if matrix[i - 1][j - 1] == '1' {
                    dp[i][j] = 1 + dp[i - 1][j].min(dp[i][j - 1]).min(dp[i - 1][j - 1]);
                    best = best.max(dp[i][j]);
                }
            }
        }
        best * best
    }
}
*/

impl Solution {
    pub fn maximal_square(matrix: Vec<Vec<char>>) -> i32 {
        let n = matrix[0].len();
        let mut dp = vec![0; n + 1];
        let mut best = 0;
        for row in &matrix {
            let mut diag = 0;
            for j in 1..=n {
                let up = dp[j];
                dp[j] = if row[j - 1] == '1' { 1 + up.min(dp[j - 1]).min(diag) } else { 0 };
                best = best.max(dp[j]);
                diag = up;
            }
        }
        best * best
    }
}
