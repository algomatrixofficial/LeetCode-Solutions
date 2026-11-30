/*
Brute Force

int* solve(char* e, int l, int r, int* size) {
    int cap = 16, n = 0;
    int* res = malloc(sizeof(int) * cap);
    for (int i = l; i < r; i++) {
        char c = e[i];
        if (c == '+' || c == '-' || c == '*') {
            int ls, rs;
            int* left = solve(e, l, i, &ls);
            int* right = solve(e, i + 1, r, &rs);
            for (int a = 0; a < ls; a++) {
                for (int b = 0; b < rs; b++) {
                    if (n == cap) {
                        cap *= 2;
                        res = realloc(res, sizeof(int) * cap);
                    }
                    int x = left[a], y = right[b];
                    res[n++] = c == '+' ? x + y : c == '-' ? x - y : x * y;
                }
            }
            free(left);
            free(right);
        }
    }
    if (n == 0) {
        int v = 0;
        for (int i = l; i < r; i++) v = v * 10 + (e[i] - '0');
        res[n++] = v;
    }
    *size = n;
    return res;
}

int* diffWaysToCompute(char* expression, int* returnSize) {
    return solve(expression, 0, strlen(expression), returnSize);
}
*/

/*
Better Approach

int* memo[25][25];
int memoSize[25][25];

int* solve(char* e, int l, int r, int* size) {
    if (memo[l][r]) {
        *size = memoSize[l][r];
        return memo[l][r];
    }
    int cap = 16, n = 0;
    int* res = malloc(sizeof(int) * cap);
    for (int i = l; i < r; i++) {
        char c = e[i];
        if (c == '+' || c == '-' || c == '*') {
            int ls, rs;
            int* left = solve(e, l, i, &ls);
            int* right = solve(e, i + 1, r, &rs);
            for (int a = 0; a < ls; a++) {
                for (int b = 0; b < rs; b++) {
                    if (n == cap) {
                        cap *= 2;
                        res = realloc(res, sizeof(int) * cap);
                    }
                    int x = left[a], y = right[b];
                    res[n++] = c == '+' ? x + y : c == '-' ? x - y : x * y;
                }
            }
        }
    }
    if (n == 0) {
        int v = 0;
        for (int i = l; i < r; i++) v = v * 10 + (e[i] - '0');
        res[n++] = v;
    }
    memo[l][r] = res;
    memoSize[l][r] = n;
    *size = n;
    return res;
}

int* diffWaysToCompute(char* expression, int* returnSize) {
    memset(memo, 0, sizeof(memo));
    int size;
    int* res = solve(expression, 0, strlen(expression), &size);
    int* out = malloc(sizeof(int) * size);
    memcpy(out, res, sizeof(int) * size);
    *returnSize = size;
    return out;
}
*/

int* diffWaysToCompute(char* expression, int* returnSize) {
    int nums[12], n = 0, num = 0;
    char ops[12];
    for (char* p = expression; *p; p++) {
        if (*p >= '0' && *p <= '9') {
            num = num * 10 + (*p - '0');
        } else {
            nums[n] = num;
            ops[n] = *p;
            n++;
            num = 0;
        }
    }
    nums[n++] = num;
    int* dp[12][12];
    int sz[12][12];
    for (int i = 0; i < n; i++) {
        dp[i][i] = malloc(sizeof(int));
        dp[i][i][0] = nums[i];
        sz[i][i] = 1;
    }
    for (int len = 2; len <= n; len++) {
        for (int i = 0; i + len - 1 < n; i++) {
            int j = i + len - 1;
            int total = 0;
            for (int k = i; k < j; k++) total += sz[i][k] * sz[k + 1][j];
            dp[i][j] = malloc(sizeof(int) * total);
            sz[i][j] = 0;
            for (int k = i; k < j; k++) {
                char op = ops[k];
                for (int a = 0; a < sz[i][k]; a++) {
                    for (int b = 0; b < sz[k + 1][j]; b++) {
                        int x = dp[i][k][a], y = dp[k + 1][j][b];
                        dp[i][j][sz[i][j]++] = op == '+' ? x + y : op == '-' ? x - y : x * y;
                    }
                }
            }
        }
    }
    *returnSize = sz[0][n - 1];
    return dp[0][n - 1];
}
