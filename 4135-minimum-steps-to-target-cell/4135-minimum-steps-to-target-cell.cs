/*
Brute Force

public class Solution {
    int[] dr = {-1, 0, 1, 0}, dc = {0, 1, 0, -1};

    int bfs(int[][] grid, int sr, int sc, int tr, int tc) {
        int m = grid.Length, n = grid[0].Length;
        int[,] dist = new int[m, n];
        for (int i = 0; i < m; i++) for (int j = 0; j < n; j++) dist[i, j] = -1;
        var q = new Queue<int[]>();
        dist[sr, sc] = 1;
        q.Enqueue(new int[]{sr, sc});
        while (!(q.Count == 0)) {
            int[] cur = q.Dequeue();
            int r = cur[0], c = cur[1];
            if (r == tr && c == tc) return dist[r, c];
            for (int d = 0; d < 4; d++) {
                if ((grid[r][c] >> d & 1) == 0) continue;
                int nr = r + dr[d], nc = c + dc[d];
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr, nc] != -1) continue;
                dist[nr, nc] = dist[r, c] + 1;
                q.Enqueue(new int[]{nr, nc});
            }
        }
        return -1;
    }

    public int MinStepsToTarget(int[][] grid, int[] target) {
        int m = grid.Length, n = grid[0].Length, best = -1;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int g = grid[r][c];
                if ((r == 0 && (g & 1) != 0) || (c == n - 1 && (g & 2) != 0) || (r == m - 1 && (g & 4) != 0) || (c == 0 && (g & 8) != 0)) {
                    int d = bfs(grid, r, c, target[0], target[1]);
                    if (d != -1 && (best == -1 || d < best)) best = d;
                }
            }
        return best;
    }
}
*/

/*
Better Approach

public class Solution {
    public int MinStepsToTarget(int[][] grid, int[] target) {
        int m = grid.Length, n = grid[0].Length;
        int[] dr = {-1, 0, 1, 0}, dc = {0, 1, 0, -1};
        int[] dist = new int[m * n];
        Array.Fill(dist, -1);
        int[] q = new int[m * n];
        int head = 0, tail = 0;
        dist[target[0] * n + target[1]] = 0;
        q[tail++] = target[0] * n + target[1];
        while (head < tail) {
            int cur = q[head++];
            int r = cur / n, c = cur % n;
            for (int d = 0; d < 4; d++) {
                if ((grid[r][c] >> d & 1) == 0) continue;
                int nr = r + dr[d], nc = c + dc[d];
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue;
                dist[nr * n + nc] = dist[cur] + 1;
                q[tail++] = nr * n + nc;
            }
        }
        int best = -1;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int g = grid[r][c], d = dist[r * n + c];
                bool entrance = (r == 0 && (g & 1) != 0) || (c == n - 1 && (g & 2) != 0) || (r == m - 1 && (g & 4) != 0) || (c == 0 && (g & 8) != 0);
                if (entrance && d != -1 && (best == -1 || d + 1 < best)) best = d + 1;
            }
        return best;
    }
}
*/

public class Solution {
    public int MinStepsToTarget(int[][] grid, int[] target) {
        int m = grid.Length, n = grid[0].Length;
        int[] dr = {-1, 0, 1, 0}, dc = {0, 1, 0, -1};
        int[] dist = new int[m * n];
        Array.Fill(dist, -1);
        int[] q = new int[m * n];
        int head = 0, tail = 0;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int g = grid[r][c];
                if ((r == 0 && (g & 1) != 0) || (c == n - 1 && (g & 2) != 0) || (r == m - 1 && (g & 4) != 0) || (c == 0 && (g & 8) != 0)) {
                    dist[r * n + c] = 1;
                    q[tail++] = r * n + c;
                }
            }
        int goal = target[0] * n + target[1];
        while (head < tail) {
            int cur = q[head++];
            if (cur == goal) return dist[cur];
            int r = cur / n, c = cur % n;
            for (int d = 0; d < 4; d++) {
                if ((grid[r][c] >> d & 1) == 0) continue;
                int nr = r + dr[d], nc = c + dc[d];
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue;
                dist[nr * n + nc] = dist[cur] + 1;
                q[tail++] = nr * n + nc;
            }
        }
        return -1;
    }
}
