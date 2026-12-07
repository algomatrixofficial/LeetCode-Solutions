/*
Brute Force

int bfsFrom(int** grid, int m, int n, int sr, int sc, int tr, int tc) {
    int dr[4] = {-1, 0, 1, 0}, dc[4] = {0, 1, 0, -1};
    int* dist = malloc(sizeof(int) * m * n);
    int* q = malloc(sizeof(int) * m * n);
    for (int i = 0; i < m * n; i++) dist[i] = -1;
    int head = 0, tail = 0, ans = -1;
    dist[sr * n + sc] = 1;
    q[tail++] = sr * n + sc;
    while (head < tail) {
        int cur = q[head++], r = cur / n, c = cur % n;
        if (r == tr && c == tc) {
            ans = dist[cur];
            break;
        }
        for (int d = 0; d < 4; d++) {
            if (!(grid[r][c] >> d & 1)) continue;
            int nr = r + dr[d], nc = c + dc[d];
            if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue;
            dist[nr * n + nc] = dist[cur] + 1;
            q[tail++] = nr * n + nc;
        }
    }
    free(dist);
    free(q);
    return ans;
}

int minStepsToTarget(int** grid, int gridSize, int* gridColSize, int* target, int targetSize) {
    int m = gridSize, n = gridColSize[0], best = -1;
    for (int r = 0; r < m; r++)
        for (int c = 0; c < n; c++) {
            int g = grid[r][c];
            if ((r == 0 && (g & 1)) || (c == n - 1 && (g & 2)) || (r == m - 1 && (g & 4)) || (c == 0 && (g & 8))) {
                int d = bfsFrom(grid, m, n, r, c, target[0], target[1]);
                if (d != -1 && (best == -1 || d < best)) best = d;
            }
        }
    return best;
}
*/

/*
Better Approach

int minStepsToTarget(int** grid, int gridSize, int* gridColSize, int* target, int targetSize) {
    int m = gridSize, n = gridColSize[0];
    int dr[4] = {-1, 0, 1, 0}, dc[4] = {0, 1, 0, -1};
    int* dist = malloc(sizeof(int) * m * n);
    int* q = malloc(sizeof(int) * m * n);
    for (int i = 0; i < m * n; i++) dist[i] = -1;
    int head = 0, tail = 0;
    dist[target[0] * n + target[1]] = 0;
    q[tail++] = target[0] * n + target[1];
    while (head < tail) {
        int cur = q[head++], r = cur / n, c = cur % n;
        for (int d = 0; d < 4; d++) {
            if (!(grid[r][c] >> d & 1)) continue;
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
            bool entrance = (r == 0 && (g & 1)) || (c == n - 1 && (g & 2)) || (r == m - 1 && (g & 4)) || (c == 0 && (g & 8));
            if (entrance && d != -1 && (best == -1 || d + 1 < best)) best = d + 1;
        }
    free(dist);
    free(q);
    return best;
}
*/

int minStepsToTarget(int** grid, int gridSize, int* gridColSize, int* target, int targetSize) {
    int m = gridSize, n = gridColSize[0];
    int dr[4] = {-1, 0, 1, 0}, dc[4] = {0, 1, 0, -1};
    int* dist = malloc(sizeof(int) * m * n);
    int* q = malloc(sizeof(int) * m * n);
    for (int i = 0; i < m * n; i++) dist[i] = -1;
    int head = 0, tail = 0, ans = -1;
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
        if (cur == goal) {
            ans = dist[cur];
            break;
        }
        int r = cur / n, c = cur % n;
        for (int d = 0; d < 4; d++) {
            if (!(grid[r][c] >> d & 1)) continue;
            int nr = r + dr[d], nc = c + dc[d];
            if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue;
            dist[nr * n + nc] = dist[cur] + 1;
            q[tail++] = nr * n + nc;
        }
    }
    free(dist);
    free(q);
    return ans;
}
