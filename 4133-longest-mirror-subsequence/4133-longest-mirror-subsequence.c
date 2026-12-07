/*
Brute Force

int longestMirrorSubsequence(int* nums, int numsSize) {
    int n = numsSize, best = 0;
    int seq[64];
    for (long long mask = 1; mask < (1LL << n); mask++) {
        int m = 0;
        for (int i = 0; i < n; i++) if (mask >> i & 1) seq[m++] = nums[i];
        int half = m / 2, left = 0, right = 0;
        for (int i = 0; i < half; i++) {
            left += seq[i];
            right += seq[m - 1 - i];
        }
        if (left == right && m > best) best = m;
    }
    return best;
}
*/

/*
Better Approach

void reach(int* nums, int from, int to, bool dp[26][1001]) {
    memset(dp, 0, sizeof(bool) * 26 * 1001);
    dp[0][500] = true;
    for (int i = from; i < to; i++) {
        int x = nums[i];
        for (int k = 25; k >= 1; k--)
            for (int s = 0; s <= 1000; s++)
                if (dp[k - 1][s] && s + x >= 0 && s + x <= 1000) dp[k][s + x] = true;
    }
}

int longestMirrorSubsequence(int* nums, int numsSize) {
    static bool left[26][1001], right[26][1001];
    int n = numsSize, best = 1;
    for (int b = 0; b <= n; b++) {
        reach(nums, 0, b, left);
        reach(nums, b, n, right);
        for (int k = 1; k < 26; k++)
            for (int s = 0; s <= 1000; s++)
                if (left[k][s] && right[k][s] && 2 * k > best) best = 2 * k;
    }
    for (int p = 0; p < n; p++) {
        reach(nums, 0, p, left);
        reach(nums, p + 1, n, right);
        for (int k = 1; k < 26; k++)
            for (int s = 0; s <= 1000; s++)
                if (left[k][s] && right[k][s] && 2 * k + 1 > best) best = 2 * k + 1;
    }
    return best;
}
*/

int longestMirrorSubsequence(int* nums, int numsSize) {
    int n = numsSize, K = n / 2 + 1, W = 1001;
    char* pre = calloc((size_t)(n + 1) * K * W, 1);
    char* suf = calloc((size_t)(n + 1) * K * W, 1);
    pre[500] = 1;
    suf[(size_t)n * K * W + 500] = 1;
    for (int i = 0; i < n; i++) {
        int x = nums[i];
        char* a = pre + (size_t)i * K * W;
        char* b = pre + (size_t)(i + 1) * K * W;
        memcpy(b, a, (size_t)K * W);
        for (int k = 1; k < K && k <= i + 1; k++) {
            int lo = 500 - 20 * (k - 1), hi = 500 + 20 * (k - 1);
            for (int s = lo; s <= hi; s++)
                if (a[(k - 1) * W + s]) b[k * W + s + x] = 1;
        }
    }
    for (int i = n - 1; i >= 0; i--) {
        int x = nums[i];
        char* a = suf + (size_t)(i + 1) * K * W;
        char* b = suf + (size_t)i * K * W;
        memcpy(b, a, (size_t)K * W);
        for (int k = 1; k < K && k <= n - i; k++) {
            int lo = 500 - 20 * (k - 1), hi = 500 + 20 * (k - 1);
            for (int s = lo; s <= hi; s++)
                if (a[(k - 1) * W + s]) b[k * W + s + x] = 1;
        }
    }
    int best = 1;
    for (int b = 0; b <= n; b++)
        for (int k = 1; k < K; k++)
            for (int s = 500 - 20 * k; s <= 500 + 20 * k; s++)
                if (pre[((size_t)b * K + k) * W + s] && suf[((size_t)b * K + k) * W + s] && 2 * k > best) best = 2 * k;
    for (int p = 0; p < n; p++)
        for (int k = 1; k < K; k++)
            for (int s = 500 - 20 * k; s <= 500 + 20 * k; s++)
                if (pre[((size_t)p * K + k) * W + s] && suf[((size_t)(p + 1) * K + k) * W + s] && 2 * k + 1 > best) best = 2 * k + 1;
    free(pre);
    free(suf);
    return best;
}
