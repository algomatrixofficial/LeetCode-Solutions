/*
Brute Force

bool build(int* nums, int n, int* order, bool* used, int pos, long long sum, long long k) {
    if (pos == n) return true;
    for (int i = 0; i < n; i++) {
        if (used[i] || sum + nums[i] == k) continue;
        used[i] = true;
        order[pos] = nums[i];
        if (build(nums, n, order, used, pos + 1, sum + nums[i], k)) return true;
        used[i] = false;
    }
    return false;
}

int* rearrangeArray(int* nums, int numsSize, long long k, int* returnSize) {
    int* order = malloc(sizeof(int) * numsSize);
    bool* used = calloc(numsSize, sizeof(bool));
    *returnSize = build(nums, numsSize, order, used, 0, 0, k) ? numsSize : 0;
    free(used);
    return order;
}
*/

/*
Better Approach

int cmpInt(const void* x, const void* y) {
    int a = *(const int*)x, b = *(const int*)y;
    return (a > b) - (a < b);
}

bool validOrder(int* a, int n, long long k) {
    long long sum = 0;
    for (int i = 0; i < n; i++) {
        sum += a[i];
        if (sum == k) return false;
    }
    return true;
}

int* rearrangeArray(int* nums, int numsSize, long long k, int* returnSize) {
    int n = numsSize;
    int* a = malloc(sizeof(int) * n);
    int* b = malloc(sizeof(int) * n);
    memcpy(a, nums, sizeof(int) * n);
    qsort(a, n, sizeof(int), cmpInt);
    *returnSize = n;
    if (validOrder(a, n, k)) return a;
    for (int i = 0; i < n; i++)
        for (int j = i + 1; j < n; j++) {
            int t = a[i]; a[i] = a[j]; a[j] = t;
            if (validOrder(a, n, k)) return a;
            t = a[i]; a[i] = a[j]; a[j] = t;
        }
    for (int j = 0; j < n; j++) {
        int idx = 0;
        for (int t = 0; t < n; t++) if (t != j) b[idx++] = a[t];
        b[idx] = a[j];
        if (validOrder(b, n, k)) return b;
    }
    *returnSize = 0;
    return a;
}
*/

int cmpInt(const void* x, const void* y) {
    int a = *(const int*)x, b = *(const int*)y;
    return (a > b) - (a < b);
}

int* rearrangeArray(int* nums, int numsSize, long long k, int* returnSize) {
    int n = numsSize;
    int* a = malloc(sizeof(int) * n);
    memcpy(a, nums, sizeof(int) * n);
    qsort(a, n, sizeof(int), cmpInt);
    *returnSize = n;
    long long sum = 0;
    for (int i = 0; i < n; i++) sum += a[i];
    if (sum == k) {
        *returnSize = 0;
        return a;
    }
    sum = 0;
    for (int i = 0; i < n; i++) {
        sum += a[i];
        if (sum > k) break;
        if (sum < k) continue;
        for (int j = i + 1; j < n; j++)
            if (a[j] != a[i]) {
                int t = a[i]; a[i] = a[j]; a[j] = t;
                return a;
            }
        for (int j = 0; j < i; j++)
            if (a[j] != a[i]) {
                int v = a[j];
                memmove(a + j, a + j + 1, sizeof(int) * (n - j - 1));
                a[n - 1] = v;
                return a;
            }
        *returnSize = 0;
        return a;
    }
    return a;
}
