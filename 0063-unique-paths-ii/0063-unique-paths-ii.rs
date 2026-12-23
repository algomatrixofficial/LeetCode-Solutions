/*
Brute Force

impl Solution {
    pub fn unique_paths_with_obstacles(obstacle_grid: Vec<Vec<i32>>) -> i32 {
        fn paths(g: &Vec<Vec<i32>>, i: usize, j: usize) -> i32 {
            let (m, n) = (g.len(), g[0].len());
            if i >= m || j >= n || g[i][j] == 1 {
                return 0;
            }
            if i == m - 1 && j == n - 1 {
                return 1;
            }
            paths(g, i + 1, j) + paths(g, i, j + 1)
        }
        paths(&obstacle_grid, 0, 0)
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn unique_paths_with_obstacles(obstacle_grid: Vec<Vec<i32>>) -> i32 {
        fn paths(g: &Vec<Vec<i32>>, i: usize, j: usize, memo: &mut Vec<Vec<i32>>) -> i32 {
            let (m, n) = (g.len(), g[0].len());
            if i >= m || j >= n || g[i][j] == 1 {
                return 0;
            }
            if i == m - 1 && j == n - 1 {
                return 1;
            }
            if memo[i][j] == -1 {
                memo[i][j] = paths(g, i + 1, j, memo) + paths(g, i, j + 1, memo);
            }
            memo[i][j]
        }
        let mut memo = vec![vec![-1; obstacle_grid[0].len()]; obstacle_grid.len()];
        paths(&obstacle_grid, 0, 0, &mut memo)
    }
}
*/

impl Solution {
    pub fn unique_paths_with_obstacles(obstacle_grid: Vec<Vec<i32>>) -> i32 {
        let n = obstacle_grid[0].len();
        let mut dp = vec![0i64; n];
        dp[0] = 1;
        for row in &obstacle_grid {
            for j in 0..n {
                if row[j] == 1 {
                    dp[j] = 0;
                } else if j > 0 {
                    dp[j] += dp[j - 1];
                }
            }
        }
        dp[n - 1] as i32
    }
}
