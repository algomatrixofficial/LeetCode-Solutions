/*
Brute Force

class Solution {
public:
    int dr[4] = {-1, 0, 1, 0}, dc[4] = {0, 1, 0, -1};

    int bfs(vector<vector<int>>& grid, int sr, int sc, int tr, int tc) {
        int m = grid.size(), n = grid[0].size();
        vector<vector<int>> dist(m, vector<int>(n, -1));
        queue<pair<int, int>> q;
        dist[sr][sc] = 1;
        q.push({sr, sc});
        while (!q.empty()) {
            auto [r, c] = q.front();
            q.pop();
            if (r == tr && c == tc) return dist[r][c];
            for (int d = 0; d < 4; d++) {
                if (!(grid[r][c] >> d & 1)) continue;
                int nr = r + dr[d], nc = c + dc[d];
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr][nc] != -1) continue;
                dist[nr][nc] = dist[r][c] + 1;
                q.push({nr, nc});
            }
        }
        return -1;
    }

    int minStepsToTarget(vector<vector<int>>& grid, vector<int>& target) {
        int m = grid.size(), n = grid[0].size(), best = -1;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int g = grid[r][c];
                if ((r == 0 && (g & 1)) || (c == n - 1 && (g & 2)) || (r == m - 1 && (g & 4)) || (c == 0 && (g & 8))) {
                    int d = bfs(grid, r, c, target[0], target[1]);
                    if (d != -1 && (best == -1 || d < best)) best = d;
                }
            }
        return best;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int minStepsToTarget(vector<vector<int>>& grid, vector<int>& target) {
        int m = grid.size(), n = grid[0].size();
        int dr[4] = {-1, 0, 1, 0}, dc[4] = {0, 1, 0, -1};
        vector<int> dist(m * n, -1);
        queue<int> q;
        dist[target[0] * n + target[1]] = 0;
        q.push(target[0] * n + target[1]);
        while (!q.empty()) {
            int cur = q.front();
            q.pop();
            int r = cur / n, c = cur % n;
            for (int d = 0; d < 4; d++) {
                if (!(grid[r][c] >> d & 1)) continue;
                int nr = r + dr[d], nc = c + dc[d];
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue;
                dist[nr * n + nc] = dist[cur] + 1;
                q.push(nr * n + nc);
            }
        }
        int best = -1;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int g = grid[r][c], d = dist[r * n + c];
                bool entrance = (r == 0 && (g & 1)) || (c == n - 1 && (g & 2)) || (r == m - 1 && (g & 4)) || (c == 0 && (g & 8));
                if (entrance && d != -1 && (best == -1 || d + 1 < best)) best = d + 1;
            }
        return best;
    }
};
*/

class Solution {
public:
    int minStepsToTarget(vector<vector<int>>& grid, vector<int>& target) {
        int m = grid.size(), n = grid[0].size();
        int dr[4] = {-1, 0, 1, 0}, dc[4] = {0, 1, 0, -1};
        vector<int> dist(m * n, -1), q(m * n);
        int head = 0, tail = 0;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int g = grid[r][c];
                if ((r == 0 && (g & 1)) || (c == n - 1 && (g & 2)) || (r == m - 1 && (g & 4)) || (c == 0 && (g & 8))) {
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
                if (!(grid[r][c] >> d & 1)) continue;
                int nr = r + dr[d], nc = c + dc[d];
                if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue;
                dist[nr * n + nc] = dist[cur] + 1;
                q[tail++] = nr * n + nc;
            }
        }
        return -1;
    }
};
