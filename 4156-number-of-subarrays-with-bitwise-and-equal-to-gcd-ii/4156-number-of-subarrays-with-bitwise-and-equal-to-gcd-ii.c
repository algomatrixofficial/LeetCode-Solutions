/*
Brute Force

int gcdOf(int a, int b) {
    while (b) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

long long* countSubarrays(int* nums, int numsSize, int** queries, int queriesSize, int* queriesColSize, int* returnSize) {
    long long* ans = calloc(queriesSize, sizeof(long long));
    *returnSize = queriesSize;
    for (int k = 0; k < queriesSize; k++) {
        int l = queries[k][0], r = queries[k][1];
        for (int i = l; i <= r; i++) {
            int a = nums[i], g = nums[i];
            for (int j = i; j <= r; j++) {
                a &= nums[j];
                g = gcdOf(g, nums[j]);
                if (a == g) ans[k]++;
            }
        }
    }
    return ans;
}
*/

int gcdOf(int a, int b) {
    while (b) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

void bitAdd(long long* b, int n, int i, long long v) {
    for (i++; i <= n + 1; i += i & -i) b[i] += v;
}

long long bitPre(long long* b, int i) {
    long long s = 0;
    for (i++; i > 0; i -= i & -i) s += b[i];
    return s;
}

long long prefixSum(long long* b1, long long* b2, int i) {
    if (i < 0) return 0;
    return bitPre(b1, i) * (i + 1) - bitPre(b2, i);
}

long long* countSubarrays(int* nums, int numsSize, int** queries, int queriesSize, int* queriesColSize, int* returnSize) {
    int n = numsSize;
    long long* b1 = calloc(n + 2, sizeof(long long));
    long long* b2 = calloc(n + 2, sizeof(long long));
    int* head = malloc(n * sizeof(int));
    int* link = malloc((queriesSize + 1) * sizeof(int));
    for (int j = 0; j < n; j++) head[j] = -1;
    for (int k = 0; k < queriesSize; k++) {
        link[k] = head[queries[k][1]];
        head[queries[k][1]] = k;
    }
    long long* ans = calloc(queriesSize + 1, sizeof(long long));
    *returnSize = queriesSize;
    int ga[70], gg[70], glo[70], ghi[70];
    int na[70], ng[70], nlo[70], nhi[70];
    int size = 0;
    for (int j = 0; j < n; j++) {
        int x = nums[j], m = 0;
        for (int k = 0; k < size; k++) {
            int a = ga[k] & x, g = gcdOf(gg[k], x);
            if (m > 0 && na[m - 1] == a && ng[m - 1] == g) nhi[m - 1] = ghi[k];
            else {
                na[m] = a;
                ng[m] = g;
                nlo[m] = glo[k];
                nhi[m] = ghi[k];
                m++;
            }
        }
        if (m > 0 && na[m - 1] == x && ng[m - 1] == x) nhi[m - 1] = j;
        else {
            na[m] = x;
            ng[m] = x;
            nlo[m] = j;
            nhi[m] = j;
            m++;
        }
        for (int k = 0; k < m; k++) {
            ga[k] = na[k];
            gg[k] = ng[k];
            glo[k] = nlo[k];
            ghi[k] = nhi[k];
            if (ga[k] == gg[k]) {
                bitAdd(b1, n, glo[k], 1);
                bitAdd(b1, n, ghi[k] + 1, -1);
                bitAdd(b2, n, glo[k], glo[k]);
                bitAdd(b2, n, ghi[k] + 1, -(long long)(ghi[k] + 1));
            }
        }
        size = m;
        for (int k = head[j]; k != -1; k = link[k])
            ans[k] = prefixSum(b1, b2, j) - prefixSum(b1, b2, queries[k][0] - 1);
    }
    free(b1);
    free(b2);
    free(head);
    free(link);
    return ans;
}
