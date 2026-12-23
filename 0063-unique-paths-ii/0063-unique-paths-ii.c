/*
Brute Force

int paths(int** g, int m, int n, int i, int j) {
    if (i >= m || j >= n || g[i][j] == 1) return 0;
    if (i == m - 1 && j == n - 1) return 1;
    return paths(g, m, n, i + 1, j) + paths(g, m, n, i, j + 1);
}

int uniquePathsWithObstacles(int** obstacleGrid, int obstacleGridSize, int* obstacleGridColSize) {
    return paths(obstacleGrid, obstacleGridSize, obstacleGridColSize[0], 0, 0);
}
*/

/*
Better Approach

int paths(int** g, int m, int n, int i, int j, int* memo) {
    if (i >= m || j >= n || g[i][j] == 1) return 0;
    if (i == m - 1 && j == n - 1) return 1;
    if (memo[i * n + j] != -1) return memo[i * n + j];
    return memo[i * n + j] = paths(g, m, n, i + 1, j, memo) + paths(g, m, n, i, j + 1, memo);
}

int uniquePathsWithObstacles(int** obstacleGrid, int obstacleGridSize, int* obstacleGridColSize) {
    int m = obstacleGridSize, n = obstacleGridColSize[0];
    int* memo = malloc(sizeof(int) * m * n);
    for (int k = 0; k < m * n; k++) memo[k] = -1;
    int ans = paths(obstacleGrid, m, n, 0, 0, memo);
    free(memo);
    return ans;
}
*/

int uniquePathsWithObstacles(int** obstacleGrid, int obstacleGridSize, int* obstacleGridColSize) {
    int n = obstacleGridColSize[0];
    long long* dp = calloc(n, sizeof(long long));
    dp[0] = 1;
    for (int i = 0; i < obstacleGridSize; i++) {
        for (int j = 0; j < n; j++) {
            if (obstacleGrid[i][j] == 1) dp[j] = 0;
            else if (j > 0) dp[j] += dp[j - 1];
        }
    }
    int ans = (int)dp[n - 1];
    free(dp);
    return ans;
}
