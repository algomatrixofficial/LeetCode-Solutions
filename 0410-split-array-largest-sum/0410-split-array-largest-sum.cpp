/*
Brute Force

class Solution {
public:
    int solve(vector<int>& nums, int i, int k) {
        int n = nums.size();
        if (k == 1) {
            int s = 0;
            for (int j = i; j < n; j++) s += nums[j];
            return s;
        }
        int best = INT_MAX, sum = 0;
        for (int j = i; j <= n - k; j++) {
            sum += nums[j];
            best = min(best, max(sum, solve(nums, j + 1, k - 1)));
        }
        return best;
    }

    int splitArray(vector<int>& nums, int k) {
        return solve(nums, 0, k);
    }
};
*/

/*
Better Approach

class Solution {
public:
    int splitArray(vector<int>& nums, int k) {
        int n = nums.size();
        vector<long long> pre(n + 1, 0);
        for (int i = 0; i < n; i++) pre[i + 1] = pre[i] + nums[i];
        vector<vector<long long>> dp(k + 1, vector<long long>(n + 1, LLONG_MAX));
        dp[0][0] = 0;
        for (int p = 1; p <= k; p++) {
            for (int i = 1; i <= n; i++) {
                for (int j = p - 1; j < i; j++) {
                    if (dp[p - 1][j] == LLONG_MAX) continue;
                    dp[p][i] = min(dp[p][i], max(dp[p - 1][j], pre[i] - pre[j]));
                }
            }
        }
        return dp[k][n];
    }
};
*/

class Solution {
public:
    bool canSplit(vector<int>& nums, int k, long long limit) {
        int parts = 1;
        long long sum = 0;
        for (int x : nums) {
            if (sum + x > limit) {
                parts++;
                sum = 0;
            }
            sum += x;
        }
        return parts <= k;
    }

    int splitArray(vector<int>& nums, int k) {
        long long lo = *max_element(nums.begin(), nums.end());
        long long hi = accumulate(nums.begin(), nums.end(), 0LL);
        while (lo < hi) {
            long long mid = lo + (hi - lo) / 2;
            if (canSplit(nums, k, mid)) hi = mid;
            else lo = mid + 1;
        }
        return lo;
    }
};
