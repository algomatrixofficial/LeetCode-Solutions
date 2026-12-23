/*
Brute Force

impl Solution {
    pub fn cherry_pickup(grid: Vec<Vec<i32>>) -> i32 {
        fn best(g: &Vec<Vec<i32>>, r: usize, c1: i32, c2: i32) -> i32 {
            let n = g[0].len() as i32;
            if c1 < 0 || c1 >= n || c2 < 0 || c2 >= n {
                return i32::MIN / 2;
            }
            let (a, b) = (c1 as usize, c2 as usize);
            let here = if a == b { g[r][a] } else { g[r][a] + g[r][b] };
            if r == g.len() - 1 {
                return here;
            }
            let mut next = i32::MIN / 2;
            for d1 in -1..=1 {
                for d2 in -1..=1 {
                    next = next.max(best(g, r + 1, c1 + d1, c2 + d2));
                }
            }
            here + next
        }
        best(&grid, 0, 0, grid[0].len() as i32 - 1)
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn cherry_pickup(grid: Vec<Vec<i32>>) -> i32 {
        fn best(g: &Vec<Vec<i32>>, r: usize, c1: i32, c2: i32, memo: &mut Vec<Vec<Vec<i32>>>) -> i32 {
            let n = g[0].len() as i32;
            if c1 < 0 || c1 >= n || c2 < 0 || c2 >= n {
                return i32::MIN / 2;
            }
            let (a, b) = (c1 as usize, c2 as usize);
            if memo[r][a][b] != -1 {
                return memo[r][a][b];
            }
            let mut res = if a == b { g[r][a] } else { g[r][a] + g[r][b] };
            if r < g.len() - 1 {
                let mut next = i32::MIN / 2;
                for d1 in -1..=1 {
                    for d2 in -1..=1 {
                        next = next.max(best(g, r + 1, c1 + d1, c2 + d2, memo));
                    }
                }
                res += next;
            }
            memo[r][a][b] = res;
            res
        }
        let (m, n) = (grid.len(), grid[0].len());
        let mut memo = vec![vec![vec![-1; n]; n]; m];
        best(&grid, 0, 0, n as i32 - 1, &mut memo)
    }
}
*/

impl Solution {
    pub fn cherry_pickup(grid: Vec<Vec<i32>>) -> i32 {
        let (m, n) = (grid.len(), grid[0].len());
        let neg = i32::MIN / 2;
        let mut dp = vec![vec![neg; n]; n];
        dp[0][n - 1] = grid[0][0] + if n > 1 { grid[0][n - 1] } else { 0 };
        for r in 1..m {
            let mut nxt = vec![vec![neg; n]; n];
            for c1 in 0..n {
                for c2 in 0..n {
                    let mut prev = neg;
                    for p1 in c1.saturating_sub(1)..=(c1 + 1).min(n - 1) {
                        for p2 in c2.saturating_sub(1)..=(c2 + 1).min(n - 1) {
                            prev = prev.max(dp[p1][p2]);
                        }
                    }
                    if prev == neg {
                        continue;
                    }
                    nxt[c1][c2] = prev + if c1 == c2 { grid[r][c1] } else { grid[r][c1] + grid[r][c2] };
                }
            }
            dp = nxt;
        }
        dp.iter().flat_map(|row| row.iter()).copied().max().unwrap().max(0)
    }
}
