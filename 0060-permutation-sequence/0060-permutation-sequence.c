/*
Brute Force

char* getPermutation(int n, int k) {
    int a[10];
    for (int i = 0; i < n; i++) a[i] = i + 1;
    for (int step = 1; step < k; step++) {
        int i = n - 2;
        while (a[i] >= a[i + 1]) i--;
        int j = n - 1;
        while (a[j] <= a[i]) j--;
        int t = a[i];
        a[i] = a[j];
        a[j] = t;
        for (int l = i + 1, r = n - 1; l < r; l++, r--) {
            t = a[l];
            a[l] = a[r];
            a[r] = t;
        }
    }
    char* res = malloc(n + 1);
    for (int i = 0; i < n; i++) res[i] = '0' + a[i];
    res[n] = '\0';
    return res;
}
*/

/*
Better Approach

int dfsPerm(int n, int k, int depth, int* used, char* path, int* count) {
    if (depth == n) return ++(*count) == k;
    for (int d = 1; d <= n; d++) {
        if (used[d]) continue;
        used[d] = 1;
        path[depth] = '0' + d;
        if (dfsPerm(n, k, depth + 1, used, path, count)) return 1;
        used[d] = 0;
    }
    return 0;
}

char* getPermutation(int n, int k) {
    int used[10] = {0};
    int count = 0;
    char* path = malloc(n + 1);
    path[n] = '\0';
    dfsPerm(n, k, 0, used, path, &count);
    return path;
}
*/

char* getPermutation(int n, int k) {
    int fact[10] = {1};
    for (int i = 1; i <= n; i++) fact[i] = fact[i - 1] * i;
    int digits[10];
    for (int i = 0; i < n; i++) digits[i] = i + 1;
    int len = n, rem = k - 1;
    char* res = malloc(n + 1);
    for (int i = n; i >= 1; i--) {
        int idx = rem / fact[i - 1];
        rem %= fact[i - 1];
        res[n - i] = '0' + digits[idx];
        for (int j = idx; j < len - 1; j++) digits[j] = digits[j + 1];
        len--;
    }
    res[n] = '\0';
    return res;
}
