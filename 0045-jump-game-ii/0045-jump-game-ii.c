/*
Brute Force

int go(int* nums, int n, int i) {
    if (i >= n - 1) return 0;
    int best = 1000000000;
    for (int s = 1; s <= nums[i]; s++) {
        int v = 1 + go(nums, n, i + s);
        if (v < best) best = v;
    }
    return best;
}

int jump(int* nums, int numsSize) {
    return go(nums, numsSize, 0);
}
*/

/*
Better Approach

int jump(int* nums, int numsSize) {
    int* dp = malloc(numsSize * sizeof(int));
    for (int i = 0; i < numsSize; i++) dp[i] = 1000000000;
    dp[numsSize - 1] = 0;
    for (int i = numsSize - 2; i >= 0; i--)
        for (int s = 1; s <= nums[i] && i + s < numsSize; s++)
            if (1 + dp[i + s] < dp[i]) dp[i] = 1 + dp[i + s];
    int ans = dp[0];
    free(dp);
    return ans;
}
*/

int jump(int* nums, int numsSize) {
    int jumps = 0, end = 0, far = 0;
    for (int i = 0; i + 1 < numsSize; i++) {
        if (i + nums[i] > far) far = i + nums[i];
        if (i == end) {
            jumps++;
            end = far;
        }
    }
    return jumps;
}
