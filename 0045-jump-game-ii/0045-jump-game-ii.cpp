/*
Brute Force

class Solution {
public:
    int jump(vector<int>& nums) {
        return go(nums, 0);
    }
    int go(vector<int>& nums, int i) {
        int n = nums.size();
        if (i >= n - 1) return 0;
        int best = 1e9;
        for (int s = 1; s <= nums[i]; s++) best = min(best, 1 + go(nums, i + s));
        return best;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int jump(vector<int>& nums) {
        int n = nums.size();
        vector<int> dp(n, 1e9);
        dp[n - 1] = 0;
        for (int i = n - 2; i >= 0; i--)
            for (int s = 1; s <= nums[i] && i + s < n; s++)
                dp[i] = min(dp[i], 1 + dp[i + s]);
        return dp[0];
    }
};
*/

class Solution {
public:
    int jump(vector<int>& nums) {
        int jumps = 0, end = 0, far = 0;
        for (int i = 0; i + 1 < nums.size(); i++) {
            far = max(far, i + nums[i]);
            if (i == end) {
                jumps++;
                end = far;
            }
        }
        return jumps;
    }
};
