/*
Brute Force

int* simulateArray(int* nums, int numsSize, int k, int* returnSize) {
    int n = numsSize;
    int* a = malloc(sizeof(int) * n);
    int* updated = malloc(sizeof(int) * n);
    memcpy(a, nums, sizeof(int) * n);
    for (int step = 0; step < k; step++) {
        memcpy(updated, a, sizeof(int) * n);
        for (int i = 0; i < n; i++) {
            if (i > 0 && a[i] > a[i - 1]) updated[i]++;
            if (i < n - 1 && a[i] <= a[i + 1]) updated[i]--;
        }
        memcpy(a, updated, sizeof(int) * n);
    }
    free(updated);
    *returnSize = n;
    return a;
}
*/

/*
Better Approach

int* simulateArray(int* nums, int numsSize, int k, int* returnSize) {
    int n = numsSize;
    int* cur = malloc(sizeof(int) * n);
    int* nxt = malloc(sizeof(int) * n);
    memcpy(cur, nums, sizeof(int) * n);
    while (k-- > 0) {
        for (int i = 0; i < n; i++) {
            int d = 0;
            if (i > 0 && cur[i] > cur[i - 1]) d++;
            if (i < n - 1 && cur[i] <= cur[i + 1]) d--;
            nxt[i] = cur[i] + d;
        }
        int* t = cur; cur = nxt; nxt = t;
    }
    free(nxt);
    *returnSize = n;
    return cur;
}
*/

int* simulateArray(int* nums, int numsSize, int k, int* returnSize) {
    int n = numsSize;
    int* a = malloc(sizeof(int) * n);
    memcpy(a, nums, sizeof(int) * n);
    while (k-- > 0) {
        int prev = a[0];
        for (int i = 0; i < n; i++) {
            int cur = a[i], d = 0;
            if (i > 0 && cur > prev) d++;
            if (i < n - 1 && cur <= a[i + 1]) d--;
            prev = cur;
            a[i] = cur + d;
        }
    }
    *returnSize = n;
    return a;
}
