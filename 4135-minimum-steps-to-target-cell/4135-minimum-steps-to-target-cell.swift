/*
Brute Force

class Solution {
    let dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1]

    func bfs(_ grid: [[Int]], _ sr: Int, _ sc: Int, _ tr: Int, _ tc: Int) -> Int {
        let m = grid.count, n = grid[0].count
        var dist = [[Int]](repeating: [Int](repeating: -1, count: n), count: m)
        dist[sr][sc] = 1
        var q = [(sr, sc)]
        var h = 0
        while h < q.count {
            let (r, c) = q[h]
            h += 1
            if r == tr && c == tc { return dist[r][c] }
            for d in 0..<4 where grid[r][c] >> d & 1 == 1 {
                let nr = r + dr[d], nc = c + dc[d]
                if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr][nc] != -1 { continue }
                dist[nr][nc] = dist[r][c] + 1
                q.append((nr, nc))
            }
        }
        return -1
    }

    func minStepsToTarget(_ grid: [[Int]], _ target: [Int]) -> Int {
        let m = grid.count, n = grid[0].count
        var best = -1
        for r in 0..<m {
            for c in 0..<n {
                let g = grid[r][c]
                if (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0) {
                    let d = bfs(grid, r, c, target[0], target[1])
                    if d != -1 && (best == -1 || d < best) { best = d }
                }
            }
        }
        return best
    }
}
*/

/*
Better Approach

class Solution {
    func minStepsToTarget(_ grid: [[Int]], _ target: [Int]) -> Int {
        let m = grid.count, n = grid[0].count
        let dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1]
        var dist = [Int](repeating: -1, count: m * n)
        var q = [Int](repeating: 0, count: m * n)
        var head = 0, tail = 0
        dist[target[0] * n + target[1]] = 0
        q[tail] = target[0] * n + target[1]
        tail += 1
        while head < tail {
            let cur = q[head]
            head += 1
            let r = cur / n, c = cur % n
            for d in 0..<4 where grid[r][c] >> d & 1 == 1 {
                let nr = r + dr[d], nc = c + dc[d]
                if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1 { continue }
                dist[nr * n + nc] = dist[cur] + 1
                q[tail] = nr * n + nc
                tail += 1
            }
        }
        var best = -1
        for r in 0..<m {
            for c in 0..<n {
                let g = grid[r][c], d = dist[r * n + c]
                let entrance = (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0)
                if entrance && d != -1 && (best == -1 || d + 1 < best) { best = d + 1 }
            }
        }
        return best
    }
}
*/

class Solution {
    func minStepsToTarget(_ grid: [[Int]], _ target: [Int]) -> Int {
        let m = grid.count, n = grid[0].count
        let dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1]
        var dist = [Int](repeating: -1, count: m * n)
        var q = [Int](repeating: 0, count: m * n)
        var head = 0, tail = 0
        for r in 0..<m {
            for c in 0..<n {
                let g = grid[r][c]
                if (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0) {
                    dist[r * n + c] = 1
                    q[tail] = r * n + c
                    tail += 1
                }
            }
        }
        let goal = target[0] * n + target[1]
        while head < tail {
            let cur = q[head]
            head += 1
            if cur == goal { return dist[cur] }
            let r = cur / n, c = cur % n
            for d in 0..<4 where grid[r][c] >> d & 1 == 1 {
                let nr = r + dr[d], nc = c + dc[d]
                if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1 { continue }
                dist[nr * n + nc] = dist[cur] + 1
                q[tail] = nr * n + nc
                tail += 1
            }
        }
        return -1
    }
}
