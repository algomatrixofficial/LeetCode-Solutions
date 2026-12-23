/*
Brute Force

bool allOnes(char** a, int i, int j, int k) {
    for (int t = 0; t <= k; t++) {
        if (a[i + k][j + t] != '1' || a[i + t][j + k] != '1') return false;
    }
    return true;
}

int maximalSquare(char** matrix, int matrixSize, int* matrixColSize) {
    int m = matrixSize, n = matrixColSize[0], best = 0;
    for (int i = 0; i < m; i++) {
        for (int j = 0; j < n; j++) {
            int k = 0;
            while (i + k < m && j + k < n && allOnes(matrix, i, j, k)) k++;
            if (k > best) best = k;
        }
    }
    return best * best;
}
*/

/*
Better Approach

int min3(int a, int b, int c) {
    int r = a < b ? a : b;
    return r < c ? r : c;
}

int maximalSquare(char** matrix, int matrixSize, int* matrixColSize) {
    int m = matrixSize, n = matrixColSize[0], best = 0;
    int* dp = calloc((m + 1) * (n + 1), sizeof(int));
    for (int i = 1; i <= m; i++) {
        for (int j = 1; j <= n; j++) {
            if (matrix[i - 1][j - 1] == '1') {
                int v = 1 + min3(dp[(i - 1) * (n + 1) + j], dp[i * (n + 1) + j - 1], dp[(i - 1) * (n + 1) + j - 1]);
                dp[i * (n + 1) + j] = v;
                if (v > best) best = v;
            }
        }
    }
    free(dp);
    return best * best;
}
*/

int min3(int a, int b, int c) {
    int r = a < b ? a : b;
    return r < c ? r : c;
}

int maximalSquare(char** matrix, int matrixSize, int* matrixColSize) {
    int n = matrixColSize[0], best = 0;
    int* dp = calloc(n + 1, sizeof(int));
    for (int i = 0; i < matrixSize; i++) {
        int diag = 0;
        for (int j = 1; j <= n; j++) {
            int up = dp[j];
            dp[j] = matrix[i][j - 1] == '1' ? 1 + min3(up, dp[j - 1], diag) : 0;
            if (dp[j] > best) best = dp[j];
            diag = up;
        }
    }
    free(dp);
    return best * best;
}
