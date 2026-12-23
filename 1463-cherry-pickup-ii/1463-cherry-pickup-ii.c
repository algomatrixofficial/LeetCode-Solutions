/*
Brute Force

int best(int** g, int m, int n, int r, int c1, int c2) {
    if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return INT_MIN;
    int here = c1 == c2 ? g[r][c1] : g[r][c1] + g[r][c2];
    if (r == m - 1) return here;
    int next = INT_MIN;
    for (int d1 = -1; d1 <= 1; d1++)
        for (int d2 = -1; d2 <= 1; d2++) {
            int v = best(g, m, n, r + 1, c1 + d1, c2 + d2);
            if (v > next) next = v;
        }
    return here + next;
}

int cherryPickup(int** grid, int gridSize, int* gridColSize) {
    return best(grid, gridSize, gridColSize[0], 0, 0, gridColSize[0] - 1);
}
*/

/*
Better Approach

int best(int** g, int m, int n, int r, int c1, int c2, int* memo) {
    if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return INT_MIN;
    int key = (r * n + c1) * n + c2;
    if (memo[key] != -1) return memo[key];
    int res = c1 == c2 ? g[r][c1] : g[r][c1] + g[r][c2];
    if (r < m - 1) {
        int next = INT_MIN;
        for (int d1 = -1; d1 <= 1; d1++)
            for (int d2 = -1; d2 <= 1; d2++) {
                int v = best(g, m, n, r + 1, c1 + d1, c2 + d2, memo);
                if (v > next) next = v;
            }
        res += next;
    }
    return memo[key] = res;
}

int cherryPickup(int** grid, int gridSize, int* gridColSize) {
    int m = gridSize, n = gridColSize[0];
    int* memo = malloc(sizeof(int) * m * n * n);
    for (int k = 0; k < m * n * n; k++) memo[k] = -1;
    int ans = best(grid, m, n, 0, 0, n - 1, memo);
    free(memo);
    return ans;
}
*/

int cherryPickup(int** grid, int gridSize, int* gridColSize) {
    int m = gridSize, n = gridColSize[0];
    int* dp = malloc(sizeof(int) * n * n);
    int* nxt = malloc(sizeof(int) * n * n);
    for (int k = 0; k < n * n; k++) dp[k] = INT_MIN;
    dp[n - 1] = grid[0][0] + (n > 1 ? grid[0][n - 1] : 0);
    for (int r = 1; r < m; r++) {
        for (int c1 = 0; c1 < n; c1++) {
            for (int c2 = 0; c2 < n; c2++) {
                int prev = INT_MIN;
                for (int p1 = c1 - 1; p1 <= c1 + 1; p1++)
                    for (int p2 = c2 - 1; p2 <= c2 + 1; p2++)
                        if (p1 >= 0 && p1 < n && p2 >= 0 && p2 < n && dp[p1 * n + p2] > prev) prev = dp[p1 * n + p2];
                nxt[c1 * n + c2] = prev == INT_MIN ? INT_MIN : prev + (c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]);
            }
        }
        int* t = dp;
        dp = nxt;
        nxt = t;
    }
    int ans = 0;
    for (int k = 0; k < n * n; k++) if (dp[k] > ans) ans = dp[k];
    free(dp);
    free(nxt);
    return ans;
}
