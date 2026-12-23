/*
Brute Force

int fall(int** a, int n, int i, int j) {
    if (j < 0 || j >= n) return INT_MAX;
    if (i == n - 1) return a[i][j];
    int best = fall(a, n, i + 1, j);
    int l = fall(a, n, i + 1, j - 1), r = fall(a, n, i + 1, j + 1);
    if (l < best) best = l;
    if (r < best) best = r;
    return a[i][j] + best;
}

int minFallingPathSum(int** matrix, int matrixSize, int* matrixColSize) {
    int ans = INT_MAX;
    for (int j = 0; j < matrixSize; j++) {
        int v = fall(matrix, matrixSize, 0, j);
        if (v < ans) ans = v;
    }
    return ans;
}
*/

/*
Better Approach

int fall(int** a, int n, int i, int j, int* memo, bool* seen) {
    if (j < 0 || j >= n) return INT_MAX;
    if (i == n - 1) return a[i][j];
    if (seen[i * n + j]) return memo[i * n + j];
    int best = fall(a, n, i + 1, j, memo, seen);
    int l = fall(a, n, i + 1, j - 1, memo, seen), r = fall(a, n, i + 1, j + 1, memo, seen);
    if (l < best) best = l;
    if (r < best) best = r;
    seen[i * n + j] = true;
    return memo[i * n + j] = a[i][j] + best;
}

int minFallingPathSum(int** matrix, int matrixSize, int* matrixColSize) {
    int n = matrixSize, ans = INT_MAX;
    int* memo = malloc(sizeof(int) * n * n);
    bool* seen = calloc(n * n, sizeof(bool));
    for (int j = 0; j < n; j++) {
        int v = fall(matrix, n, 0, j, memo, seen);
        if (v < ans) ans = v;
    }
    free(memo);
    free(seen);
    return ans;
}
*/

int minFallingPathSum(int** matrix, int matrixSize, int* matrixColSize) {
    int n = matrixSize;
    int* dp = malloc(sizeof(int) * n);
    int* cur = malloc(sizeof(int) * n);
    for (int j = 0; j < n; j++) dp[j] = matrix[0][j];
    for (int i = 1; i < n; i++) {
        for (int j = 0; j < n; j++) {
            int best = dp[j];
            if (j > 0 && dp[j - 1] < best) best = dp[j - 1];
            if (j < n - 1 && dp[j + 1] < best) best = dp[j + 1];
            cur[j] = matrix[i][j] + best;
        }
        int* t = dp;
        dp = cur;
        cur = t;
    }
    int ans = INT_MAX;
    for (int j = 0; j < n; j++) if (dp[j] < ans) ans = dp[j];
    free(dp);
    free(cur);
    return ans;
}
