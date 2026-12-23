/*
Brute Force

long long goGood(int* nums, int n, int i, int prev) {
    if (i == n) return 1;
    long long total = 0;
    for (int v = 1; v <= nums[i]; v++)
        if (i == 0 || abs(v - prev) <= 1) total = (total + goGood(nums, n, i + 1, v)) % 1000000007;
    return total;
}

int countGoodArrays(int* nums, int numsSize) {
    return goGood(nums, numsSize, 0, 0);
}
*/

int countGoodArrays(int* nums, int numsSize) {
    const long long MOD = 1000000007;
    long long dp[102] = {0}, nd[102];
    for (int v = 1; v <= nums[0]; v++) dp[v] = 1;
    for (int i = 1; i < numsSize; i++) {
        for (int v = 0; v < 102; v++) nd[v] = 0;
        for (int v = 1; v <= nums[i]; v++) nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD;
        for (int v = 0; v < 102; v++) dp[v] = nd[v];
    }
    long long total = 0;
    for (int v = 1; v <= 100; v++) total = (total + dp[v]) % MOD;
    return total;
}
