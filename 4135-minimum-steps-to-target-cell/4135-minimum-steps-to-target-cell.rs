/*
Brute Force

use std::collections::VecDeque;

impl Solution {
    fn bfs(grid: &Vec<Vec<i32>>, sr: usize, sc: usize, tr: usize, tc: usize) -> i32 {
        let (m, n) = (grid.len() as i32, grid[0].len() as i32);
        let (dr, dc) = ([-1, 0, 1, 0], [0, 1, 0, -1]);
        let mut dist = vec![vec![-1; n as usize]; m as usize];
        let mut q = VecDeque::new();
        dist[sr][sc] = 1;
        q.push_back((sr, sc));
        while let Some((r, c)) = q.pop_front() {
            if r == tr && c == tc {
                return dist[r][c];
            }
            for d in 0..4 {
                if grid[r][c] >> d & 1 == 0 {
                    continue;
                }
                let (nr, nc) = (r as i32 + dr[d], c as i32 + dc[d]);
                if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr as usize][nc as usize] != -1 {
                    continue;
                }
                dist[nr as usize][nc as usize] = dist[r][c] + 1;
                q.push_back((nr as usize, nc as usize));
            }
        }
        -1
    }

    pub fn min_steps_to_target(grid: Vec<Vec<i32>>, target: Vec<i32>) -> i32 {
        let (m, n) = (grid.len(), grid[0].len());
        let mut best = -1;
        for r in 0..m {
            for c in 0..n {
                let g = grid[r][c];
                if (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0) {
                    let d = Self::bfs(&grid, r, c, target[0] as usize, target[1] as usize);
                    if d != -1 && (best == -1 || d < best) {
                        best = d;
                    }
                }
            }
        }
        best
    }
}
*/

/*
Better Approach

impl Solution {
    pub fn min_steps_to_target(grid: Vec<Vec<i32>>, target: Vec<i32>) -> i32 {
        let (m, n) = (grid.len() as i32, grid[0].len() as i32);
        let (dr, dc) = ([-1, 0, 1, 0], [0, 1, 0, -1]);
        let mut dist = vec![-1; (m * n) as usize];
        let mut q: Vec<i32> = Vec::with_capacity((m * n) as usize);
        let start = target[0] * n + target[1];
        dist[start as usize] = 0;
        q.push(start);
        let mut h = 0;
        while h < q.len() {
            let cur = q[h];
            h += 1;
            let (r, c) = (cur / n, cur % n);
            for d in 0..4 {
                if grid[r as usize][c as usize] >> d & 1 == 0 {
                    continue;
                }
                let (nr, nc) = (r + dr[d], c + dc[d]);
                if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[(nr * n + nc) as usize] != -1 {
                    continue;
                }
                dist[(nr * n + nc) as usize] = dist[cur as usize] + 1;
                q.push(nr * n + nc);
            }
        }
        let mut best = -1;
        for r in 0..m {
            for c in 0..n {
                let g = grid[r as usize][c as usize];
                let d = dist[(r * n + c) as usize];
                let entrance = (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0);
                if entrance && d != -1 && (best == -1 || d + 1 < best) {
                    best = d + 1;
                }
            }
        }
        best
    }
}
*/

impl Solution {
    pub fn min_steps_to_target(grid: Vec<Vec<i32>>, target: Vec<i32>) -> i32 {
        let (m, n) = (grid.len() as i32, grid[0].len() as i32);
        let (dr, dc) = ([-1, 0, 1, 0], [0, 1, 0, -1]);
        let mut dist = vec![-1; (m * n) as usize];
        let mut q: Vec<i32> = Vec::with_capacity((m * n) as usize);
        for r in 0..m {
            for c in 0..n {
                let g = grid[r as usize][c as usize];
                if (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0) {
                    dist[(r * n + c) as usize] = 1;
                    q.push(r * n + c);
                }
            }
        }
        let goal = target[0] * n + target[1];
        let mut h = 0;
        while h < q.len() {
            let cur = q[h];
            h += 1;
            if cur == goal {
                return dist[cur as usize];
            }
            let (r, c) = (cur / n, cur % n);
            for d in 0..4 {
                if grid[r as usize][c as usize] >> d & 1 == 0 {
                    continue;
                }
                let (nr, nc) = (r + dr[d], c + dc[d]);
                if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[(nr * n + nc) as usize] != -1 {
                    continue;
                }
                dist[(nr * n + nc) as usize] = dist[cur as usize] + 1;
                q.push(nr * n + nc);
            }
        }
        -1
    }
}
