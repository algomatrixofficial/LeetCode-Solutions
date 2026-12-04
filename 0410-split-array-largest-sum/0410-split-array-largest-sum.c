/*
Brute Force

int solve(int* nums, int n, int i, int k) {
    if (k == 1) {
        int s = 0;
        for (int j = i; j < n; j++) s += nums[j];
        return s;
    }
    int best = INT_MAX, sum = 0;
    for (int j = i; j <= n - k; j++) {
        sum += nums[j];
        int rest = solve(nums, n, j + 1, k - 1);
        int cur = sum > rest ? sum : rest;
        if (cur < best) best = cur;
    }
    return best;
}

int splitArray(int* nums, int numsSize, int k) {
    return solve(nums, numsSize, 0, k);
}
*/

/*
Better Approach

int splitArray(int* nums, int numsSize, int k) {
    int n = numsSize;
    long long* pre = calloc(n + 1, sizeof(long long));
    for (int i = 0; i < n; i++) pre[i + 1] = pre[i] + nums[i];
    long long* dp = malloc(sizeof(long long) * (k + 1) * (n + 1));
    for (int i = 0; i < (k + 1) * (n + 1); i++) dp[i] = LLONG_MAX;
    dp[0] = 0;
    for (int p = 1; p <= k; p++) {
        for (int i = 1; i <= n; i++) {
            for (int j = p - 1; j < i; j++) {
                long long prev = dp[(p - 1) * (n + 1) + j];
                if (prev == LLONG_MAX) continue;
                long long seg = pre[i] - pre[j];
                long long cur = prev > seg ? prev : seg;
                if (cur < dp[p * (n + 1) + i]) dp[p * (n + 1) + i] = cur;
            }
        }
    }
    int ans = dp[k * (n + 1) + n];
    free(pre);
    free(dp);
    return ans;
}
*/

bool canSplit(int* nums, int n, int k, long long limit) {
    int parts = 1;
    long long sum = 0;
    for (int i = 0; i < n; i++) {
        if (sum + nums[i] > limit) {
            parts++;
            sum = 0;
        }
        sum += nums[i];
    }
    return parts <= k;
}

int splitArray(int* nums, int numsSize, int k) {
    long long lo = 0, hi = 0;
    for (int i = 0; i < numsSize; i++) {
        if (nums[i] > lo) lo = nums[i];
        hi += nums[i];
    }
    while (lo < hi) {
        long long mid = lo + (hi - lo) / 2;
        if (canSplit(nums, numsSize, k, mid)) hi = mid;
        else lo = mid + 1;
    }
    return lo;
}
