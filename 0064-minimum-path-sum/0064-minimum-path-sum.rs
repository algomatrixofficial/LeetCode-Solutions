/*
Brute Force

impl Solution {
    pub fn min_path_sum(grid: Vec<Vec<i32>>) -> i32 {
        fn best(g: &Vec<Vec<i32>>, i: usize, j: usize) -> i32 {
            let (m, n) = (g.len(), g[0].len());
            if i == m - 1 && j == n - 1 {
                return g[i][j];
            }
            if i == m - 1 {
                return g[i][j] + best(g, i, j + 1);
            }
            if j == n - 1 {
                return g[i][j] + best(g, i + 1, j);
            }
            g[i][j] + best(g, i + 1, j).min(best(g, i, j + 1))
        }
        best(&grid, 0, 0)
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn min_path_sum(grid: Vec<Vec<i32>>) -> i32 {
        fn best(g: &Vec<Vec<i32>>, i: usize, j: usize, memo: &mut Vec<Vec<i32>>) -> i32 {
            let (m, n) = (g.len(), g[0].len());
            if i == m - 1 && j == n - 1 {
                return g[i][j];
            }
            if memo[i][j] != -1 {
                return memo[i][j];
            }
            let res = if i == m - 1 {
                g[i][j] + best(g, i, j + 1, memo)
            } else if j == n - 1 {
                g[i][j] + best(g, i + 1, j, memo)
            } else {
                g[i][j] + best(g, i + 1, j, memo).min(best(g, i, j + 1, memo))
            };
            memo[i][j] = res;
            res
        }
        let mut memo = vec![vec![-1; grid[0].len()]; grid.len()];
        best(&grid, 0, 0, &mut memo)
    }
}
*/

impl Solution {
    pub fn min_path_sum(grid: Vec<Vec<i32>>) -> i32 {
        let n = grid[0].len();
        let mut dp = vec![i32::MAX; n];
        dp[0] = 0;
        for row in &grid {
            for j in 0..n {
                let from_left = if j > 0 { dp[j - 1] } else { i32::MAX };
                dp[j] = row[j] + dp[j].min(from_left);
            }
        }
        dp[n - 1]
    }
}
