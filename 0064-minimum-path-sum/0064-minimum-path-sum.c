/*
Brute Force

int best(int** g, int m, int n, int i, int j) {
    if (i == m - 1 && j == n - 1) return g[i][j];
    if (i == m - 1) return g[i][j] + best(g, m, n, i, j + 1);
    if (j == n - 1) return g[i][j] + best(g, m, n, i + 1, j);
    int down = best(g, m, n, i + 1, j), right = best(g, m, n, i, j + 1);
    return g[i][j] + (down < right ? down : right);
}

int minPathSum(int** grid, int gridSize, int* gridColSize) {
    return best(grid, gridSize, gridColSize[0], 0, 0);
}
*/

/*
Better Approach

int best(int** g, int m, int n, int i, int j, int* memo) {
    if (i == m - 1 && j == n - 1) return g[i][j];
    if (memo[i * n + j] != -1) return memo[i * n + j];
    int res;
    if (i == m - 1) res = g[i][j] + best(g, m, n, i, j + 1, memo);
    else if (j == n - 1) res = g[i][j] + best(g, m, n, i + 1, j, memo);
    else {
        int down = best(g, m, n, i + 1, j, memo), right = best(g, m, n, i, j + 1, memo);
        res = g[i][j] + (down < right ? down : right);
    }
    return memo[i * n + j] = res;
}

int minPathSum(int** grid, int gridSize, int* gridColSize) {
    int m = gridSize, n = gridColSize[0];
    int* memo = malloc(sizeof(int) * m * n);
    for (int k = 0; k < m * n; k++) memo[k] = -1;
    int ans = best(grid, m, n, 0, 0, memo);
    free(memo);
    return ans;
}
*/

int minPathSum(int** grid, int gridSize, int* gridColSize) {
    int n = gridColSize[0];
    int* dp = malloc(sizeof(int) * n);
    for (int j = 0; j < n; j++) dp[j] = INT_MAX;
    dp[0] = 0;
    for (int i = 0; i < gridSize; i++) {
        for (int j = 0; j < n; j++) {
            int fromLeft = j > 0 ? dp[j - 1] : INT_MAX;
            dp[j] = grid[i][j] + (dp[j] < fromLeft ? dp[j] : fromLeft);
        }
    }
    int ans = dp[n - 1];
    free(dp);
    return ans;
}
