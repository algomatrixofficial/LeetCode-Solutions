/*
Brute Force

class Solution {
    const int MOD = 1e9 + 7;

    long long go(vector<int>& nums, int i, int prev) {
        if (i == nums.size()) return 1;
        long long total = 0;
        for (int v = 1; v <= nums[i]; v++)
            if (i == 0 || abs(v - prev) <= 1) total = (total + go(nums, i + 1, v)) % MOD;
        return total;
    }
public:
    int countGoodArrays(vector<int>& nums) {
        return go(nums, 0, 0);
    }
};
*/

class Solution {
public:
    int countGoodArrays(vector<int>& nums) {
        const long long MOD = 1e9 + 7;
        vector<long long> dp(102, 0), nd(102, 0);
        for (int v = 1; v <= nums[0]; v++) dp[v] = 1;
        for (int i = 1; i < nums.size(); i++) {
            fill(nd.begin(), nd.end(), 0);
            for (int v = 1; v <= nums[i]; v++) nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD;
            swap(dp, nd);
        }
        long long total = 0;
        for (int v = 1; v <= 100; v++) total = (total + dp[v]) % MOD;
        return total;
    }
};
