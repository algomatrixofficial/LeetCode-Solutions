/*
Brute Force

class Solution {
public:
    int longestMirrorSubsequence(vector<int>& nums) {
        int n = nums.size(), best = 0;
        for (long long mask = 1; mask < (1LL << n); mask++) {
            vector<int> seq;
            for (int i = 0; i < n; i++) if (mask >> i & 1) seq.push_back(nums[i]);
            int m = seq.size(), half = m / 2, left = 0, right = 0;
            for (int i = 0; i < half; i++) left += seq[i], right += seq[m - 1 - i];
            if (left == right) best = max(best, m);
        }
        return best;
    }
};
*/

/*
Better Approach

class Solution {
public:
    vector<vector<bool>> reach(vector<int>& nums, int from, int to) {
        vector<vector<bool>> dp(26, vector<bool>(1001, false));
        dp[0][500] = true;
        for (int i = from; i < to; i++) {
            int x = nums[i];
            for (int k = 25; k >= 1; k--)
                for (int s = 0; s <= 1000; s++)
                    if (dp[k - 1][s] && s + x >= 0 && s + x <= 1000) dp[k][s + x] = true;
        }
        return dp;
    }

    int longestMirrorSubsequence(vector<int>& nums) {
        int n = nums.size(), best = 1;
        for (int b = 0; b <= n; b++) {
            auto left = reach(nums, 0, b), right = reach(nums, b, n);
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (left[k][s] && right[k][s]) best = max(best, 2 * k);
        }
        for (int p = 0; p < n; p++) {
            auto left = reach(nums, 0, p), right = reach(nums, p + 1, n);
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (left[k][s] && right[k][s]) best = max(best, 2 * k + 1);
        }
        return best;
    }
};
*/

class Solution {
public:
    int longestMirrorSubsequence(vector<int>& nums) {
        int n = nums.size();
        vector<vector<bitset<1001>>> pre(n + 1, vector<bitset<1001>>(26)), suf(n + 2, vector<bitset<1001>>(26));
        pre[0][0][500] = 1;
        suf[n][0][500] = 1;
        for (int i = 0; i < n; i++) {
            int x = nums[i];
            for (int k = 0; k < 26; k++) {
                pre[i + 1][k] = pre[i][k];
                if (k) pre[i + 1][k] |= x >= 0 ? pre[i][k - 1] << x : pre[i][k - 1] >> -x;
            }
        }
        for (int i = n - 1; i >= 0; i--) {
            int x = nums[i];
            for (int k = 0; k < 26; k++) {
                suf[i][k] = suf[i + 1][k];
                if (k) suf[i][k] |= x >= 0 ? suf[i + 1][k - 1] << x : suf[i + 1][k - 1] >> -x;
            }
        }
        int best = 1;
        for (int b = 0; b <= n; b++)
            for (int k = 1; k < 26; k++)
                if ((pre[b][k] & suf[b][k]).any()) best = max(best, 2 * k);
        for (int p = 0; p < n; p++)
            for (int k = 1; k < 26; k++)
                if ((pre[p][k] & suf[p + 1][k]).any()) best = max(best, 2 * k + 1);
        return best;
    }
};
