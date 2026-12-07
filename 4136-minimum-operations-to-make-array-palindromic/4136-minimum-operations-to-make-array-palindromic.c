/*
Brute Force

int minOperations(int* nums, int numsSize) {
    int n = numsSize, ops = 0;
    int* a = malloc(sizeof(int) * n);
    memcpy(a, nums, sizeof(int) * n);
    while (1) {
        int i = 0;
        while (i < n / 2 && a[i] == a[n - 1 - i]) i++;
        if (i == n / 2) break;
        int x = a[i], y = a[n - 1 - i];
        for (int j = 0; j < n; j++) if (a[j] == x) a[j] = y;
        ops++;
    }
    free(a);
    return ops;
}
*/

/*
Better Approach

int cmpInt(const void* x, const void* y) {
    int a = *(const int*)x, b = *(const int*)y;
    return (a > b) - (a < b);
}

int indexOf(int* vals, int k, int x) {
    int lo = 0, hi = k - 1;
    while (lo < hi) {
        int mid = (lo + hi) / 2;
        if (vals[mid] < x) lo = mid + 1;
        else hi = mid;
    }
    return lo;
}

int minOperations(int* nums, int numsSize) {
    int n = numsSize, k = 0;
    int* vals = malloc(sizeof(int) * n);
    memcpy(vals, nums, sizeof(int) * n);
    qsort(vals, n, sizeof(int), cmpInt);
    for (int i = 0; i < n; i++) if (i == 0 || vals[i] != vals[i - 1]) vals[k++] = vals[i];
    int* head = malloc(sizeof(int) * k);
    int* next = malloc(sizeof(int) * n);
    int* to = malloc(sizeof(int) * n);
    int edges = 0;
    for (int i = 0; i < k; i++) head[i] = -1;
    for (int i = 0; i < n / 2; i++) {
        int x = indexOf(vals, k, nums[i]), y = indexOf(vals, k, nums[n - 1 - i]);
        if (x == y) continue;
        to[edges] = y; next[edges] = head[x]; head[x] = edges++;
        to[edges] = x; next[edges] = head[y]; head[y] = edges++;
    }
    bool* seen = calloc(k, sizeof(bool));
    int* stack = malloc(sizeof(int) * k);
    int ops = 0;
    for (int s = 0; s < k; s++) {
        if (seen[s] || head[s] == -1) continue;
        int top = 0, size = 0;
        stack[top++] = s;
        seen[s] = true;
        while (top) {
            int v = stack[--top];
            size++;
            for (int e = head[v]; e != -1; e = next[e])
                if (!seen[to[e]]) {
                    seen[to[e]] = true;
                    stack[top++] = to[e];
                }
        }
        ops += size - 1;
    }
    free(vals); free(head); free(next); free(to); free(seen); free(stack);
    return ops;
}
*/

int cmpInt(const void* x, const void* y) {
    int a = *(const int*)x, b = *(const int*)y;
    return (a > b) - (a < b);
}

int indexOf(int* vals, int k, int x) {
    int lo = 0, hi = k - 1;
    while (lo < hi) {
        int mid = (lo + hi) / 2;
        if (vals[mid] < x) lo = mid + 1;
        else hi = mid;
    }
    return lo;
}

int findRoot(int* parent, int x) {
    while (parent[x] != x) {
        parent[x] = parent[parent[x]];
        x = parent[x];
    }
    return x;
}

int minOperations(int* nums, int numsSize) {
    int n = numsSize, k = 0, ops = 0;
    int* vals = malloc(sizeof(int) * n);
    memcpy(vals, nums, sizeof(int) * n);
    qsort(vals, n, sizeof(int), cmpInt);
    for (int i = 0; i < n; i++) if (i == 0 || vals[i] != vals[i - 1]) vals[k++] = vals[i];
    int* parent = malloc(sizeof(int) * k);
    for (int i = 0; i < k; i++) parent[i] = i;
    for (int i = 0; i < n / 2; i++) {
        int a = findRoot(parent, indexOf(vals, k, nums[i]));
        int b = findRoot(parent, indexOf(vals, k, nums[n - 1 - i]));
        if (a != b) {
            parent[a] = b;
            ops++;
        }
    }
    free(vals);
    free(parent);
    return ops;
}
