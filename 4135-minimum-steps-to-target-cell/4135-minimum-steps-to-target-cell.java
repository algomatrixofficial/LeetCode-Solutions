/*
Brute Force

class Solution {
    int[] dr = {-1, 0, 1, 0}, dc = {0, 1, 0, -1};

    int bfs(int[][] grid, int sr, int sc, int tr, int tc) {
        int m = grid.length, n = grid[0].length;
        int[][] dist = new int[m][n];
        for (int[] row : dist) Arrays.fill(row, -1);
        Deque<int[]> q = new ArrayDeque<>();
        dist[sr][sc] = 1;
        q.add(new int[]{sr, sc});
        while (!q.isEmpty()) {
            int[] cur = q.poll();
            int r = cur[0], c = cur[1];
            if (r == tr && c == tc) return dist[r][c];
            for (int d = 0; d < 4; d++) {
                if ((grid[r][c] >> d & 1) == 0) continue;
                int nr = r + dr[d], nc = c + dc[d];
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr][nc] != -1) continue;
                dist[nr][nc] = dist[r][c] + 1;
                q.add(new int[]{nr, nc});
            }
        }
        return -1;
    }

    public int minStepsToTarget(int[][] grid, int[] target) {
        int m = grid.length, n = grid[0].length, best = -1;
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

class Solution {
    public int minStepsToTarget(int[][] grid, int[] target) {
        int m = grid.length, n = grid[0].length;
        int[] dr = {-1, 0, 1, 0}, dc = {0, 1, 0, -1};
        int[] dist = new int[m * n];
        Arrays.fill(dist, -1);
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
                boolean entrance = (r == 0 && (g & 1) != 0) || (c == n - 1 && (g & 2) != 0) || (r == m - 1 && (g & 4) != 0) || (c == 0 && (g & 8) != 0);
                if (entrance && d != -1 && (best == -1 || d + 1 < best)) best = d + 1;
            }
        return best;
    }
}
*/

class Solution {
    public int minStepsToTarget(int[][] grid, int[] target) {
        int m = grid.length, n = grid[0].length;
        int[] dr = {-1, 0, 1, 0}, dc = {0, 1, 0, -1};
        int[] dist = new int[m * n];
        Arrays.fill(dist, -1);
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
